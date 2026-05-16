;; Auto-generated. Do not edit!


(when (boundp 'airfar_planner::RouteGoal)
  (if (not (find-package "AIRFAR_PLANNER"))
    (make-package "AIRFAR_PLANNER"))
  (shadow 'RouteGoal (find-package "AIRFAR_PLANNER")))
(unless (find-package "AIRFAR_PLANNER::ROUTEGOAL")
  (make-package "AIRFAR_PLANNER::ROUTEGOAL"))

(in-package "ROS")
;;//! \htmlinclude RouteGoal.msg.html
(if (not (find-package "GEOMETRY_MSGS"))
  (ros::roseus-add-msgs "geometry_msgs"))
(if (not (find-package "STD_MSGS"))
  (ros::roseus-add-msgs "std_msgs"))


(defclass airfar_planner::RouteGoal
  :super ros::object
  :slots (_header _is_free_nav _position ))

(defmethod airfar_planner::RouteGoal
  (:init
   (&key
    ((:header __header) (instance std_msgs::Header :init))
    ((:is_free_nav __is_free_nav) nil)
    ((:position __position) (instance geometry_msgs::Point :init))
    )
   (send-super :init)
   (setq _header __header)
   (setq _is_free_nav __is_free_nav)
   (setq _position __position)
   self)
  (:header
   (&rest __header)
   (if (keywordp (car __header))
       (send* _header __header)
     (progn
       (if __header (setq _header (car __header)))
       _header)))
  (:is_free_nav
   (&optional (__is_free_nav :null))
   (if (not (eq __is_free_nav :null)) (setq _is_free_nav __is_free_nav)) _is_free_nav)
  (:position
   (&rest __position)
   (if (keywordp (car __position))
       (send* _position __position)
     (progn
       (if __position (setq _position (car __position)))
       _position)))
  (:serialization-length
   ()
   (+
    ;; std_msgs/Header _header
    (send _header :serialization-length)
    ;; bool _is_free_nav
    1
    ;; geometry_msgs/Point _position
    (send _position :serialization-length)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; std_msgs/Header _header
       (send _header :serialize s)
     ;; bool _is_free_nav
       (if _is_free_nav (write-byte -1 s) (write-byte 0 s))
     ;; geometry_msgs/Point _position
       (send _position :serialize s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; std_msgs/Header _header
     (send _header :deserialize buf ptr-) (incf ptr- (send _header :serialization-length))
   ;; bool _is_free_nav
     (setq _is_free_nav (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; geometry_msgs/Point _position
     (send _position :deserialize buf ptr-) (incf ptr- (send _position :serialization-length))
   ;;
   self)
  )

(setf (get airfar_planner::RouteGoal :md5sum-) "8de8bd5dc3a4ef0c10b742394fe62e95")
(setf (get airfar_planner::RouteGoal :datatype-) "airfar_planner/RouteGoal")
(setf (get airfar_planner::RouteGoal :definition-)
      "Header header
bool is_free_nav
geometry_msgs/Point position
================================================================================
MSG: std_msgs/Header
# Standard metadata for higher-level stamped data types.
# This is generally used to communicate timestamped data 
# in a particular coordinate frame.
# 
# sequence ID: consecutively increasing ID 
uint32 seq
#Two-integer timestamp that is expressed as:
# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')
# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')
# time-handling sugar is provided by the client library
time stamp
#Frame this data is associated with
string frame_id

================================================================================
MSG: geometry_msgs/Point
# This contains the position of a point in free space
float64 x
float64 y
float64 z

")



(provide :airfar_planner/RouteGoal "8de8bd5dc3a4ef0c10b742394fe62e95")


