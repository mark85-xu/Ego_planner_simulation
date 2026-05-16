#!/usr/bin/env python3
"""
Publish TF transformation from /mavros/local_position/pose
Maps local_position data to map -> base_link TF
Fallback for MAVROS tf plugin if it doesn't work
"""

import rospy
import tf2_ros
import geometry_msgs.msg
from geometry_msgs.msg import PoseStamped
import sys

class LocalPositionTFPublisher:
    def __init__(self):
        rospy.init_node('local_position_tf_publisher', anonymous=False)
        self.tf_broadcaster = tf2_ros.TransformBroadcaster()
        self.msg_count = 0
        self.last_log_time = rospy.Time.now()
        
        rospy.loginfo("[local_position_tf] Node started, waiting for /mavros/local_position/pose...")
        
        # Subscribe to local position
        self.sub = rospy.Subscriber('/mavros/local_position/pose', PoseStamped, self.pose_callback, queue_size=10)
        
        rospy.loginfo("[local_position_tf] Subscribed to /mavros/local_position/pose")
        rospy.loginfo("[local_position_tf] Publishing TF: map -> base_link")
        
        rospy.spin()
    
    def pose_callback(self, msg):
        """Publish TF based on local position"""
        try:
            # Create transform
            t = geometry_msgs.msg.TransformStamped()
            t.header.stamp = msg.header.stamp
            t.header.frame_id = "map"
            t.child_frame_id = "base_link"
            
            # Copy position
            t.transform.translation = msg.pose.position
            
            # Copy orientation
            t.transform.rotation = msg.pose.orientation
            
            # Publish
            self.tf_broadcaster.sendTransform(t)
            
            self.msg_count += 1
            
            # Log periodically (every 50 messages, ~5s at 10Hz)
            now = rospy.Time.now()
            if (now - self.last_log_time).to_sec() > 5.0:
                rospy.loginfo("[local_position_tf] Published %d transforms, latest: pos=(%.2f, %.2f, %.2f)" % 
                            (self.msg_count, 
                             t.transform.translation.x,
                             t.transform.translation.y,
                             t.transform.translation.z))
                self.last_log_time = now
            
        except Exception as e:
            rospy.logerr("[local_position_tf] Error publishing TF: " + str(e))
            import traceback
            rospy.logerr(traceback.format_exc())

if __name__ == '__main__':
    try:
        node = LocalPositionTFPublisher()
    except rospy.ROSInterruptException:
        rospy.loginfo("[local_position_tf] Shutting down")
    except Exception as e:
        rospy.logerr("[local_position_tf] Fatal error: " + str(e))
        import traceback
        rospy.logerr(traceback.format_exc())
        sys.exit(1)
