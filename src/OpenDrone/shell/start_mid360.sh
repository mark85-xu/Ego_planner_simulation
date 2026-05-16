#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="/home/fairyone"
EGO_WS="$ROOT_DIR/Ego_planner_simulation"
PX4_WS="$ROOT_DIR/PX4-Autopilot"
PX4_ROOTFS="$PX4_WS/build/px4_sitl_default/rootfs"
PX4_ETC="$PX4_WS/build/px4_sitl_default/etc"
REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

SRC="$REPO_ROOT/opendrone/sitl_config/outdoor_mid360.launch"
DEST="$PX4_WS/launch/outdoor_mid360.launch"

if [[ ! -d "$PX4_WS/launch" ]]; then
    echo "[mid360] PX4 launch directory not found: $PX4_WS/launch"
    exit 1
fi

# Check if source and dest are different files before copying
if [[ ! -f "$DEST" ]] || [[ "$(stat -c '%i' "$SRC")" != "$(stat -c '%i' "$DEST")" ]]; then
    rm -f "$DEST" && cp "$SRC" "$DEST"
fi

echo "[mid360] using PX4 launch: $PX4_WS/launch/outdoor_mid360.launch"

echo "[mid360] sourcing ROS and workspace environments"
source /opt/ros/noetic/setup.bash
source "$EGO_WS/devel/setup.bash"
source "$EGO_WS/src/Mid360_px4_sim_plugin/gazebo_setup.bash"
source "$PX4_WS/Tools/simulation/gazebo-classic/setup_gazebo.bash" "$PX4_WS" "$PX4_WS/build/px4_sitl_default"

# Restore ROS_PACKAGE_PATH to include px4 package
export ROS_PACKAGE_PATH="${ROS_PACKAGE_PATH}:$PX4_WS"

cleanup() {
    echo "[mid360] cleaning up child processes..."
    local child_pids
    child_pids="$(jobs -pr)"
    if [[ -n "$child_pids" ]]; then
        kill $child_pids 2>/dev/null || true
    fi
}
trap cleanup INT TERM EXIT

echo "[mid360] starting Gazebo and PX4 SITL via roslaunch..."
roslaunch px4 outdoor_mid360.launch &
PX4_LAUNCH_PID=$!

echo "[mid360] waiting for Gazebo and PX4 to initialize (15s)..."
sleep 15

echo "[mid360] starting PX4 SITL binary from rootfs..."
if [[ ! -d "$PX4_ROOTFS" ]]; then
    echo "[mid360] PX4 rootfs not found: $PX4_ROOTFS"
    exit 1
fi
if [[ ! -d "$PX4_ETC" ]]; then
    echo "[mid360] PX4 etc directory not found: $PX4_ETC"
    exit 1
fi
if pgrep -x px4 >/dev/null 2>&1; then
    echo "[mid360] PX4 binary already running"
else
    (cd "$PX4_ROOTFS" && PX4_SIM_MODEL=gazebo-classic_iris "$PX4_WS/build/px4_sitl_default/bin/px4" "$PX4_ETC" > "$PX4_WS/build/px4_sitl_default/px4_mid360.log" 2>&1) &
    PX4_PID=$!
    echo "[mid360] PX4 SITL pid: $PX4_PID"
fi

echo "[mid360] waiting for ROS master..."
sleep 3
until timeout 1 bash -c 'echo > /dev/tcp/127.0.0.1/11311' 2>/dev/null; do
    sleep 1
done

# Wait for MAVROS to connect (max 60s, with periodic diagnostics)
echo "[mid360] waiting for MAVROS connection (60s timeout, checking every 5s)..."
MAVROS_WAIT=0
MAX_MAVROS_WAIT=60
until rostopic echo -n1 /mavros/state 2>/dev/null | grep -q "connected: True"; do
    if [[ $MAVROS_WAIT -ge $MAX_MAVROS_WAIT ]]; then
        echo "[mid360] ✗ MAVROS connection timeout after ${MAX_MAVROS_WAIT}s"
        echo "[mid360]"
        echo "[mid360] Diagnostic info:"
        echo "[mid360]   Running PX4 processes:"
        pgrep -fa "px4" | head -3 || echo "[mid360]     (none found)"
        echo "[mid360]   PX4 log tail:"
        tail -n 20 "$PX4_WS/build/px4_sitl_default/px4_mid360.log" 2>/dev/null || echo "[mid360]     (log not available)"
        echo "[mid360]   MAVROS node status:"
        rosnode info /mavros 2>/dev/null | head -5 || echo "[mid360]     (node not responding)"
        echo "[mid360]"
        echo "[mid360] Try:"
        echo "[mid360]   1. Verify PX4 initialized: rostopic list | grep mavros"
        echo "[mid360]   2. Check MAVROS logs: roslaunch output"
        echo "[mid360]   3. Manual connection test: rostopic echo /mavros/state"
        break
    fi
    if [[ $((MAVROS_WAIT % 5)) -eq 0 ]]; then
        echo "[mid360]   ... waiting ($MAVROS_WAIT/$MAX_MAVROS_WAIT)s"
    fi
    sleep 1
    MAVROS_WAIT=$((MAVROS_WAIT+1))
done

if rostopic echo -n1 /mavros/state 2>/dev/null | grep -q "connected: True"; then
    echo "[mid360] ✓ MAVROS connected"
else
    echo "[mid360] ✗ MAVROS not connected (continuing anyway)"
fi

if ! rostopic echo -n1 /mavros/state 2>/dev/null | grep -q "connected: True"; then
    echo "[mid360] ✗ MAVROS is still disconnected; odom and TF will not be available"
    echo "[mid360]   Check PX4 startup, MAVLink port, and roslaunch logs before continuing"
    exit 1
fi

# Wait for a real local position message before starting the controllers
echo "[mid360] waiting for /mavros/local_position/pose (30s timeout)..."
POSE_WAIT=0
MAX_POSE_WAIT=30
until rostopic echo -n1 /mavros/local_position/pose >/dev/null 2>&1 || [[ $POSE_WAIT -ge $MAX_POSE_WAIT ]]; do
    if [[ $((POSE_WAIT % 5)) -eq 0 ]] && [[ $POSE_WAIT -gt 0 ]]; then
        echo "[mid360] ... still waiting for local position ($POSE_WAIT/$MAX_POSE_WAIT)"
    fi
    sleep 1
    POSE_WAIT=$((POSE_WAIT+1))
done

if rostopic echo -n1 /mavros/local_position/pose >/dev/null 2>&1; then
    echo "[mid360] ✓ /mavros/local_position/pose available"
else
    echo "[mid360] ✗ /mavros/local_position/pose not available after ${MAX_POSE_WAIT}s"
    echo "[mid360]   The planner will not get odom; check PX4 EKF2 and MAVROS connection"
    exit 1
fi

# Wait for TF (map -> livox_link) with timeout
echo "[mid360] waiting for TF map->livox_link (30s timeout)..."
TF_WAIT=0
MAX_TF_WAIT=30
until rosrun tf tf_echo map livox_link >/dev/null 2>&1 || [[ $TF_WAIT -ge $MAX_TF_WAIT ]]; do
    if [[ $((TF_WAIT % 5)) -eq 0 ]] && [[ $TF_WAIT -gt 0 ]]; then
        echo "[mid360] ... still waiting ($TF_WAIT/$MAX_TF_WAIT)"
    fi
    sleep 1
    TF_WAIT=$((TF_WAIT+1))
done

if rosrun tf tf_echo map livox_link >/dev/null 2>&1; then
    echo "[mid360] ✓ TF map->livox_link available"
else
    echo "[mid360] ✗ TF map->livox_link not available (may be caused by MAVROS not connected)"
fi

echo "[mid360] starting geometric_controller"
roslaunch opendrone sitl_geometric_controller.launch &
CTRL_PID=$!

sleep 3

echo "[mid360] starting ego_planner_mid360"
roslaunch opendrone sitl_ego_planner_mid360.launch &
PLANNER_PID=$!

echo "[mid360] ========================="
echo "[mid360] All systems started"
echo "[mid360] ========================="
echo "[mid360] PIDs:"
echo "[mid360]   Gazebo/PX4 launch: $PX4_LAUNCH_PID"
echo "[mid360]   Controller: $CTRL_PID"
echo "[mid360]   Planner: $PLANNER_PID"
echo "[mid360]"
echo "[mid360] Press Ctrl+C to stop all processes"
echo "[mid360] ========================="

# Wait for all processes
wait "$PX4_LAUNCH_PID" "$CTRL_PID" "$PLANNER_PID" 2>/dev/null || true
