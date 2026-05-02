#!/usr/bin/env python3
"""
Publish a single goal point to ego_planner via /move_base_simple/goal.

Usage:
    rosrun opendrone send_goal.py 3.0 2.0 1.5
    rosrun opendrone send_goal.py --x 3.0 --y 2.0 --z 1.5
"""
import sys
import argparse
import rospy
from geometry_msgs.msg import PoseStamped


def send_goal(x, y, z):
    rospy.init_node('send_goal', anonymous=True)
    pub = rospy.Publisher('/move_base_simple/goal', PoseStamped, queue_size=1)

    # Wait for subscriber (ego_planner) to connect
    rospy.sleep(0.5)

    msg = PoseStamped()
    msg.header.stamp = rospy.Time.now()
    msg.header.frame_id = 'world'
    msg.pose.position.x = x
    msg.pose.position.y = y
    msg.pose.position.z = z
    msg.pose.orientation.w = 1.0  # identity quaternion

    pub.publish(msg)
    rospy.loginfo("Goal sent: x=%.2f  y=%.2f  z=%.2f", x, y, z)
    rospy.sleep(0.2)  # give time for message to be delivered


def main():
    parser = argparse.ArgumentParser(description='Send goal to ego_planner')
    parser.add_argument('--x', type=float, default=-2.0)
    parser.add_argument('--y', type=float, default=2.0)
    parser.add_argument('--z', type=float, default=0.5)

    # Also support positional args: send_goal.py x y z
    args, positional = parser.parse_known_args()

    if positional:
        coords = [float(v) for v in positional]
        x = coords[0] if len(coords) > 0 else 0.0
        y = coords[1] if len(coords) > 1 else 0.0
        z = coords[2] if len(coords) > 2 else 1.0
    else:
        if args.x is None or args.y is None:
            parser.error("Provide x and y coordinates (positional or --x/--y flags)")
        x, y, z = args.x, args.y, args.z

    send_goal(x, y, z)


if __name__ == '__main__':
    main()
