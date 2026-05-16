# generated from genmsg/cmake/pkg-genmsg.cmake.em

message(STATUS "airfar_planner: 5 messages, 0 services")

set(MSG_I_FLAGS "-Iairfar_planner:/home/fairyone/Ego_planner_simulation/src/OpenDrone/planner/airfar_planner/msg;-Istd_msgs:/opt/ros/noetic/share/std_msgs/cmake/../msg;-Igeometry_msgs:/opt/ros/noetic/share/geometry_msgs/cmake/../msg")

# Find all generators
find_package(gencpp REQUIRED)
find_package(geneus REQUIRED)
find_package(genlisp REQUIRED)
find_package(gennodejs REQUIRED)
find_package(genpy REQUIRED)

add_custom_target(airfar_planner_generate_messages ALL)

# verify that message/service dependencies have not changed since configure



get_filename_component(_filename "/home/fairyone/Ego_planner_simulation/src/OpenDrone/planner/airfar_planner/msg/NavNode.msg" NAME_WE)
add_custom_target(_airfar_planner_generate_messages_check_deps_${_filename}
  COMMAND ${CATKIN_ENV} ${PYTHON_EXECUTABLE} ${GENMSG_CHECK_DEPS_SCRIPT} "airfar_planner" "/home/fairyone/Ego_planner_simulation/src/OpenDrone/planner/airfar_planner/msg/NavNode.msg" "geometry_msgs/Point:std_msgs/Header"
)

get_filename_component(_filename "/home/fairyone/Ego_planner_simulation/src/OpenDrone/planner/airfar_planner/msg/NavGraph.msg" NAME_WE)
add_custom_target(_airfar_planner_generate_messages_check_deps_${_filename}
  COMMAND ${CATKIN_ENV} ${PYTHON_EXECUTABLE} ${GENMSG_CHECK_DEPS_SCRIPT} "airfar_planner" "/home/fairyone/Ego_planner_simulation/src/OpenDrone/planner/airfar_planner/msg/NavGraph.msg" "airfar_planner/NavNode:geometry_msgs/Point:std_msgs/Header"
)

get_filename_component(_filename "/home/fairyone/Ego_planner_simulation/src/OpenDrone/planner/airfar_planner/msg/VisNode.msg" NAME_WE)
add_custom_target(_airfar_planner_generate_messages_check_deps_${_filename}
  COMMAND ${CATKIN_ENV} ${PYTHON_EXECUTABLE} ${GENMSG_CHECK_DEPS_SCRIPT} "airfar_planner" "/home/fairyone/Ego_planner_simulation/src/OpenDrone/planner/airfar_planner/msg/VisNode.msg" "geometry_msgs/Point:std_msgs/Header"
)

get_filename_component(_filename "/home/fairyone/Ego_planner_simulation/src/OpenDrone/planner/airfar_planner/msg/VisGraph.msg" NAME_WE)
add_custom_target(_airfar_planner_generate_messages_check_deps_${_filename}
  COMMAND ${CATKIN_ENV} ${PYTHON_EXECUTABLE} ${GENMSG_CHECK_DEPS_SCRIPT} "airfar_planner" "/home/fairyone/Ego_planner_simulation/src/OpenDrone/planner/airfar_planner/msg/VisGraph.msg" "geometry_msgs/Point:airfar_planner/VisNode:std_msgs/Header"
)

get_filename_component(_filename "/home/fairyone/Ego_planner_simulation/src/OpenDrone/planner/airfar_planner/msg/RouteGoal.msg" NAME_WE)
add_custom_target(_airfar_planner_generate_messages_check_deps_${_filename}
  COMMAND ${CATKIN_ENV} ${PYTHON_EXECUTABLE} ${GENMSG_CHECK_DEPS_SCRIPT} "airfar_planner" "/home/fairyone/Ego_planner_simulation/src/OpenDrone/planner/airfar_planner/msg/RouteGoal.msg" "geometry_msgs/Point:std_msgs/Header"
)

#
#  langs = gencpp;geneus;genlisp;gennodejs;genpy
#

### Section generating for lang: gencpp
### Generating Messages
_generate_msg_cpp(airfar_planner
  "/home/fairyone/Ego_planner_simulation/src/OpenDrone/planner/airfar_planner/msg/NavNode.msg"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/geometry_msgs/cmake/../msg/Point.msg;/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg"
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/airfar_planner
)
_generate_msg_cpp(airfar_planner
  "/home/fairyone/Ego_planner_simulation/src/OpenDrone/planner/airfar_planner/msg/NavGraph.msg"
  "${MSG_I_FLAGS}"
  "/home/fairyone/Ego_planner_simulation/src/OpenDrone/planner/airfar_planner/msg/NavNode.msg;/opt/ros/noetic/share/geometry_msgs/cmake/../msg/Point.msg;/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg"
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/airfar_planner
)
_generate_msg_cpp(airfar_planner
  "/home/fairyone/Ego_planner_simulation/src/OpenDrone/planner/airfar_planner/msg/VisNode.msg"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/geometry_msgs/cmake/../msg/Point.msg;/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg"
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/airfar_planner
)
_generate_msg_cpp(airfar_planner
  "/home/fairyone/Ego_planner_simulation/src/OpenDrone/planner/airfar_planner/msg/VisGraph.msg"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/geometry_msgs/cmake/../msg/Point.msg;/home/fairyone/Ego_planner_simulation/src/OpenDrone/planner/airfar_planner/msg/VisNode.msg;/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg"
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/airfar_planner
)
_generate_msg_cpp(airfar_planner
  "/home/fairyone/Ego_planner_simulation/src/OpenDrone/planner/airfar_planner/msg/RouteGoal.msg"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/geometry_msgs/cmake/../msg/Point.msg;/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg"
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/airfar_planner
)

### Generating Services

### Generating Module File
_generate_module_cpp(airfar_planner
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/airfar_planner
  "${ALL_GEN_OUTPUT_FILES_cpp}"
)

add_custom_target(airfar_planner_generate_messages_cpp
  DEPENDS ${ALL_GEN_OUTPUT_FILES_cpp}
)
add_dependencies(airfar_planner_generate_messages airfar_planner_generate_messages_cpp)

# add dependencies to all check dependencies targets
get_filename_component(_filename "/home/fairyone/Ego_planner_simulation/src/OpenDrone/planner/airfar_planner/msg/NavNode.msg" NAME_WE)
add_dependencies(airfar_planner_generate_messages_cpp _airfar_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/fairyone/Ego_planner_simulation/src/OpenDrone/planner/airfar_planner/msg/NavGraph.msg" NAME_WE)
add_dependencies(airfar_planner_generate_messages_cpp _airfar_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/fairyone/Ego_planner_simulation/src/OpenDrone/planner/airfar_planner/msg/VisNode.msg" NAME_WE)
add_dependencies(airfar_planner_generate_messages_cpp _airfar_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/fairyone/Ego_planner_simulation/src/OpenDrone/planner/airfar_planner/msg/VisGraph.msg" NAME_WE)
add_dependencies(airfar_planner_generate_messages_cpp _airfar_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/fairyone/Ego_planner_simulation/src/OpenDrone/planner/airfar_planner/msg/RouteGoal.msg" NAME_WE)
add_dependencies(airfar_planner_generate_messages_cpp _airfar_planner_generate_messages_check_deps_${_filename})

# target for backward compatibility
add_custom_target(airfar_planner_gencpp)
add_dependencies(airfar_planner_gencpp airfar_planner_generate_messages_cpp)

# register target for catkin_package(EXPORTED_TARGETS)
list(APPEND ${PROJECT_NAME}_EXPORTED_TARGETS airfar_planner_generate_messages_cpp)

### Section generating for lang: geneus
### Generating Messages
_generate_msg_eus(airfar_planner
  "/home/fairyone/Ego_planner_simulation/src/OpenDrone/planner/airfar_planner/msg/NavNode.msg"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/geometry_msgs/cmake/../msg/Point.msg;/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg"
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/airfar_planner
)
_generate_msg_eus(airfar_planner
  "/home/fairyone/Ego_planner_simulation/src/OpenDrone/planner/airfar_planner/msg/NavGraph.msg"
  "${MSG_I_FLAGS}"
  "/home/fairyone/Ego_planner_simulation/src/OpenDrone/planner/airfar_planner/msg/NavNode.msg;/opt/ros/noetic/share/geometry_msgs/cmake/../msg/Point.msg;/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg"
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/airfar_planner
)
_generate_msg_eus(airfar_planner
  "/home/fairyone/Ego_planner_simulation/src/OpenDrone/planner/airfar_planner/msg/VisNode.msg"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/geometry_msgs/cmake/../msg/Point.msg;/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg"
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/airfar_planner
)
_generate_msg_eus(airfar_planner
  "/home/fairyone/Ego_planner_simulation/src/OpenDrone/planner/airfar_planner/msg/VisGraph.msg"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/geometry_msgs/cmake/../msg/Point.msg;/home/fairyone/Ego_planner_simulation/src/OpenDrone/planner/airfar_planner/msg/VisNode.msg;/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg"
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/airfar_planner
)
_generate_msg_eus(airfar_planner
  "/home/fairyone/Ego_planner_simulation/src/OpenDrone/planner/airfar_planner/msg/RouteGoal.msg"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/geometry_msgs/cmake/../msg/Point.msg;/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg"
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/airfar_planner
)

### Generating Services

### Generating Module File
_generate_module_eus(airfar_planner
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/airfar_planner
  "${ALL_GEN_OUTPUT_FILES_eus}"
)

add_custom_target(airfar_planner_generate_messages_eus
  DEPENDS ${ALL_GEN_OUTPUT_FILES_eus}
)
add_dependencies(airfar_planner_generate_messages airfar_planner_generate_messages_eus)

# add dependencies to all check dependencies targets
get_filename_component(_filename "/home/fairyone/Ego_planner_simulation/src/OpenDrone/planner/airfar_planner/msg/NavNode.msg" NAME_WE)
add_dependencies(airfar_planner_generate_messages_eus _airfar_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/fairyone/Ego_planner_simulation/src/OpenDrone/planner/airfar_planner/msg/NavGraph.msg" NAME_WE)
add_dependencies(airfar_planner_generate_messages_eus _airfar_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/fairyone/Ego_planner_simulation/src/OpenDrone/planner/airfar_planner/msg/VisNode.msg" NAME_WE)
add_dependencies(airfar_planner_generate_messages_eus _airfar_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/fairyone/Ego_planner_simulation/src/OpenDrone/planner/airfar_planner/msg/VisGraph.msg" NAME_WE)
add_dependencies(airfar_planner_generate_messages_eus _airfar_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/fairyone/Ego_planner_simulation/src/OpenDrone/planner/airfar_planner/msg/RouteGoal.msg" NAME_WE)
add_dependencies(airfar_planner_generate_messages_eus _airfar_planner_generate_messages_check_deps_${_filename})

# target for backward compatibility
add_custom_target(airfar_planner_geneus)
add_dependencies(airfar_planner_geneus airfar_planner_generate_messages_eus)

# register target for catkin_package(EXPORTED_TARGETS)
list(APPEND ${PROJECT_NAME}_EXPORTED_TARGETS airfar_planner_generate_messages_eus)

### Section generating for lang: genlisp
### Generating Messages
_generate_msg_lisp(airfar_planner
  "/home/fairyone/Ego_planner_simulation/src/OpenDrone/planner/airfar_planner/msg/NavNode.msg"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/geometry_msgs/cmake/../msg/Point.msg;/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg"
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/airfar_planner
)
_generate_msg_lisp(airfar_planner
  "/home/fairyone/Ego_planner_simulation/src/OpenDrone/planner/airfar_planner/msg/NavGraph.msg"
  "${MSG_I_FLAGS}"
  "/home/fairyone/Ego_planner_simulation/src/OpenDrone/planner/airfar_planner/msg/NavNode.msg;/opt/ros/noetic/share/geometry_msgs/cmake/../msg/Point.msg;/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg"
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/airfar_planner
)
_generate_msg_lisp(airfar_planner
  "/home/fairyone/Ego_planner_simulation/src/OpenDrone/planner/airfar_planner/msg/VisNode.msg"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/geometry_msgs/cmake/../msg/Point.msg;/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg"
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/airfar_planner
)
_generate_msg_lisp(airfar_planner
  "/home/fairyone/Ego_planner_simulation/src/OpenDrone/planner/airfar_planner/msg/VisGraph.msg"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/geometry_msgs/cmake/../msg/Point.msg;/home/fairyone/Ego_planner_simulation/src/OpenDrone/planner/airfar_planner/msg/VisNode.msg;/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg"
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/airfar_planner
)
_generate_msg_lisp(airfar_planner
  "/home/fairyone/Ego_planner_simulation/src/OpenDrone/planner/airfar_planner/msg/RouteGoal.msg"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/geometry_msgs/cmake/../msg/Point.msg;/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg"
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/airfar_planner
)

### Generating Services

### Generating Module File
_generate_module_lisp(airfar_planner
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/airfar_planner
  "${ALL_GEN_OUTPUT_FILES_lisp}"
)

add_custom_target(airfar_planner_generate_messages_lisp
  DEPENDS ${ALL_GEN_OUTPUT_FILES_lisp}
)
add_dependencies(airfar_planner_generate_messages airfar_planner_generate_messages_lisp)

# add dependencies to all check dependencies targets
get_filename_component(_filename "/home/fairyone/Ego_planner_simulation/src/OpenDrone/planner/airfar_planner/msg/NavNode.msg" NAME_WE)
add_dependencies(airfar_planner_generate_messages_lisp _airfar_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/fairyone/Ego_planner_simulation/src/OpenDrone/planner/airfar_planner/msg/NavGraph.msg" NAME_WE)
add_dependencies(airfar_planner_generate_messages_lisp _airfar_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/fairyone/Ego_planner_simulation/src/OpenDrone/planner/airfar_planner/msg/VisNode.msg" NAME_WE)
add_dependencies(airfar_planner_generate_messages_lisp _airfar_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/fairyone/Ego_planner_simulation/src/OpenDrone/planner/airfar_planner/msg/VisGraph.msg" NAME_WE)
add_dependencies(airfar_planner_generate_messages_lisp _airfar_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/fairyone/Ego_planner_simulation/src/OpenDrone/planner/airfar_planner/msg/RouteGoal.msg" NAME_WE)
add_dependencies(airfar_planner_generate_messages_lisp _airfar_planner_generate_messages_check_deps_${_filename})

# target for backward compatibility
add_custom_target(airfar_planner_genlisp)
add_dependencies(airfar_planner_genlisp airfar_planner_generate_messages_lisp)

# register target for catkin_package(EXPORTED_TARGETS)
list(APPEND ${PROJECT_NAME}_EXPORTED_TARGETS airfar_planner_generate_messages_lisp)

### Section generating for lang: gennodejs
### Generating Messages
_generate_msg_nodejs(airfar_planner
  "/home/fairyone/Ego_planner_simulation/src/OpenDrone/planner/airfar_planner/msg/NavNode.msg"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/geometry_msgs/cmake/../msg/Point.msg;/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg"
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/airfar_planner
)
_generate_msg_nodejs(airfar_planner
  "/home/fairyone/Ego_planner_simulation/src/OpenDrone/planner/airfar_planner/msg/NavGraph.msg"
  "${MSG_I_FLAGS}"
  "/home/fairyone/Ego_planner_simulation/src/OpenDrone/planner/airfar_planner/msg/NavNode.msg;/opt/ros/noetic/share/geometry_msgs/cmake/../msg/Point.msg;/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg"
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/airfar_planner
)
_generate_msg_nodejs(airfar_planner
  "/home/fairyone/Ego_planner_simulation/src/OpenDrone/planner/airfar_planner/msg/VisNode.msg"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/geometry_msgs/cmake/../msg/Point.msg;/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg"
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/airfar_planner
)
_generate_msg_nodejs(airfar_planner
  "/home/fairyone/Ego_planner_simulation/src/OpenDrone/planner/airfar_planner/msg/VisGraph.msg"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/geometry_msgs/cmake/../msg/Point.msg;/home/fairyone/Ego_planner_simulation/src/OpenDrone/planner/airfar_planner/msg/VisNode.msg;/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg"
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/airfar_planner
)
_generate_msg_nodejs(airfar_planner
  "/home/fairyone/Ego_planner_simulation/src/OpenDrone/planner/airfar_planner/msg/RouteGoal.msg"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/geometry_msgs/cmake/../msg/Point.msg;/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg"
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/airfar_planner
)

### Generating Services

### Generating Module File
_generate_module_nodejs(airfar_planner
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/airfar_planner
  "${ALL_GEN_OUTPUT_FILES_nodejs}"
)

add_custom_target(airfar_planner_generate_messages_nodejs
  DEPENDS ${ALL_GEN_OUTPUT_FILES_nodejs}
)
add_dependencies(airfar_planner_generate_messages airfar_planner_generate_messages_nodejs)

# add dependencies to all check dependencies targets
get_filename_component(_filename "/home/fairyone/Ego_planner_simulation/src/OpenDrone/planner/airfar_planner/msg/NavNode.msg" NAME_WE)
add_dependencies(airfar_planner_generate_messages_nodejs _airfar_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/fairyone/Ego_planner_simulation/src/OpenDrone/planner/airfar_planner/msg/NavGraph.msg" NAME_WE)
add_dependencies(airfar_planner_generate_messages_nodejs _airfar_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/fairyone/Ego_planner_simulation/src/OpenDrone/planner/airfar_planner/msg/VisNode.msg" NAME_WE)
add_dependencies(airfar_planner_generate_messages_nodejs _airfar_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/fairyone/Ego_planner_simulation/src/OpenDrone/planner/airfar_planner/msg/VisGraph.msg" NAME_WE)
add_dependencies(airfar_planner_generate_messages_nodejs _airfar_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/fairyone/Ego_planner_simulation/src/OpenDrone/planner/airfar_planner/msg/RouteGoal.msg" NAME_WE)
add_dependencies(airfar_planner_generate_messages_nodejs _airfar_planner_generate_messages_check_deps_${_filename})

# target for backward compatibility
add_custom_target(airfar_planner_gennodejs)
add_dependencies(airfar_planner_gennodejs airfar_planner_generate_messages_nodejs)

# register target for catkin_package(EXPORTED_TARGETS)
list(APPEND ${PROJECT_NAME}_EXPORTED_TARGETS airfar_planner_generate_messages_nodejs)

### Section generating for lang: genpy
### Generating Messages
_generate_msg_py(airfar_planner
  "/home/fairyone/Ego_planner_simulation/src/OpenDrone/planner/airfar_planner/msg/NavNode.msg"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/geometry_msgs/cmake/../msg/Point.msg;/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg"
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/airfar_planner
)
_generate_msg_py(airfar_planner
  "/home/fairyone/Ego_planner_simulation/src/OpenDrone/planner/airfar_planner/msg/NavGraph.msg"
  "${MSG_I_FLAGS}"
  "/home/fairyone/Ego_planner_simulation/src/OpenDrone/planner/airfar_planner/msg/NavNode.msg;/opt/ros/noetic/share/geometry_msgs/cmake/../msg/Point.msg;/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg"
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/airfar_planner
)
_generate_msg_py(airfar_planner
  "/home/fairyone/Ego_planner_simulation/src/OpenDrone/planner/airfar_planner/msg/VisNode.msg"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/geometry_msgs/cmake/../msg/Point.msg;/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg"
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/airfar_planner
)
_generate_msg_py(airfar_planner
  "/home/fairyone/Ego_planner_simulation/src/OpenDrone/planner/airfar_planner/msg/VisGraph.msg"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/geometry_msgs/cmake/../msg/Point.msg;/home/fairyone/Ego_planner_simulation/src/OpenDrone/planner/airfar_planner/msg/VisNode.msg;/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg"
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/airfar_planner
)
_generate_msg_py(airfar_planner
  "/home/fairyone/Ego_planner_simulation/src/OpenDrone/planner/airfar_planner/msg/RouteGoal.msg"
  "${MSG_I_FLAGS}"
  "/opt/ros/noetic/share/geometry_msgs/cmake/../msg/Point.msg;/opt/ros/noetic/share/std_msgs/cmake/../msg/Header.msg"
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/airfar_planner
)

### Generating Services

### Generating Module File
_generate_module_py(airfar_planner
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/airfar_planner
  "${ALL_GEN_OUTPUT_FILES_py}"
)

add_custom_target(airfar_planner_generate_messages_py
  DEPENDS ${ALL_GEN_OUTPUT_FILES_py}
)
add_dependencies(airfar_planner_generate_messages airfar_planner_generate_messages_py)

# add dependencies to all check dependencies targets
get_filename_component(_filename "/home/fairyone/Ego_planner_simulation/src/OpenDrone/planner/airfar_planner/msg/NavNode.msg" NAME_WE)
add_dependencies(airfar_planner_generate_messages_py _airfar_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/fairyone/Ego_planner_simulation/src/OpenDrone/planner/airfar_planner/msg/NavGraph.msg" NAME_WE)
add_dependencies(airfar_planner_generate_messages_py _airfar_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/fairyone/Ego_planner_simulation/src/OpenDrone/planner/airfar_planner/msg/VisNode.msg" NAME_WE)
add_dependencies(airfar_planner_generate_messages_py _airfar_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/fairyone/Ego_planner_simulation/src/OpenDrone/planner/airfar_planner/msg/VisGraph.msg" NAME_WE)
add_dependencies(airfar_planner_generate_messages_py _airfar_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/fairyone/Ego_planner_simulation/src/OpenDrone/planner/airfar_planner/msg/RouteGoal.msg" NAME_WE)
add_dependencies(airfar_planner_generate_messages_py _airfar_planner_generate_messages_check_deps_${_filename})

# target for backward compatibility
add_custom_target(airfar_planner_genpy)
add_dependencies(airfar_planner_genpy airfar_planner_generate_messages_py)

# register target for catkin_package(EXPORTED_TARGETS)
list(APPEND ${PROJECT_NAME}_EXPORTED_TARGETS airfar_planner_generate_messages_py)



if(gencpp_INSTALL_DIR AND EXISTS ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/airfar_planner)
  # install generated code
  install(
    DIRECTORY ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/airfar_planner
    DESTINATION ${gencpp_INSTALL_DIR}
  )
endif()
if(TARGET std_msgs_generate_messages_cpp)
  add_dependencies(airfar_planner_generate_messages_cpp std_msgs_generate_messages_cpp)
endif()
if(TARGET geometry_msgs_generate_messages_cpp)
  add_dependencies(airfar_planner_generate_messages_cpp geometry_msgs_generate_messages_cpp)
endif()

if(geneus_INSTALL_DIR AND EXISTS ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/airfar_planner)
  # install generated code
  install(
    DIRECTORY ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/airfar_planner
    DESTINATION ${geneus_INSTALL_DIR}
  )
endif()
if(TARGET std_msgs_generate_messages_eus)
  add_dependencies(airfar_planner_generate_messages_eus std_msgs_generate_messages_eus)
endif()
if(TARGET geometry_msgs_generate_messages_eus)
  add_dependencies(airfar_planner_generate_messages_eus geometry_msgs_generate_messages_eus)
endif()

if(genlisp_INSTALL_DIR AND EXISTS ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/airfar_planner)
  # install generated code
  install(
    DIRECTORY ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/airfar_planner
    DESTINATION ${genlisp_INSTALL_DIR}
  )
endif()
if(TARGET std_msgs_generate_messages_lisp)
  add_dependencies(airfar_planner_generate_messages_lisp std_msgs_generate_messages_lisp)
endif()
if(TARGET geometry_msgs_generate_messages_lisp)
  add_dependencies(airfar_planner_generate_messages_lisp geometry_msgs_generate_messages_lisp)
endif()

if(gennodejs_INSTALL_DIR AND EXISTS ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/airfar_planner)
  # install generated code
  install(
    DIRECTORY ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/airfar_planner
    DESTINATION ${gennodejs_INSTALL_DIR}
  )
endif()
if(TARGET std_msgs_generate_messages_nodejs)
  add_dependencies(airfar_planner_generate_messages_nodejs std_msgs_generate_messages_nodejs)
endif()
if(TARGET geometry_msgs_generate_messages_nodejs)
  add_dependencies(airfar_planner_generate_messages_nodejs geometry_msgs_generate_messages_nodejs)
endif()

if(genpy_INSTALL_DIR AND EXISTS ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/airfar_planner)
  install(CODE "execute_process(COMMAND \"/usr/bin/python3\" -m compileall \"${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/airfar_planner\")")
  # install generated code
  install(
    DIRECTORY ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/airfar_planner
    DESTINATION ${genpy_INSTALL_DIR}
  )
endif()
if(TARGET std_msgs_generate_messages_py)
  add_dependencies(airfar_planner_generate_messages_py std_msgs_generate_messages_py)
endif()
if(TARGET geometry_msgs_generate_messages_py)
  add_dependencies(airfar_planner_generate_messages_py geometry_msgs_generate_messages_py)
endif()
