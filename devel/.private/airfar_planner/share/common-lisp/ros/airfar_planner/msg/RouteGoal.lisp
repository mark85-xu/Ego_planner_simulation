; Auto-generated. Do not edit!


(cl:in-package airfar_planner-msg)


;//! \htmlinclude RouteGoal.msg.html

(cl:defclass <RouteGoal> (roslisp-msg-protocol:ros-message)
  ((header
    :reader header
    :initarg :header
    :type std_msgs-msg:Header
    :initform (cl:make-instance 'std_msgs-msg:Header))
   (is_free_nav
    :reader is_free_nav
    :initarg :is_free_nav
    :type cl:boolean
    :initform cl:nil)
   (position
    :reader position
    :initarg :position
    :type geometry_msgs-msg:Point
    :initform (cl:make-instance 'geometry_msgs-msg:Point)))
)

(cl:defclass RouteGoal (<RouteGoal>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <RouteGoal>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'RouteGoal)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name airfar_planner-msg:<RouteGoal> is deprecated: use airfar_planner-msg:RouteGoal instead.")))

(cl:ensure-generic-function 'header-val :lambda-list '(m))
(cl:defmethod header-val ((m <RouteGoal>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader airfar_planner-msg:header-val is deprecated.  Use airfar_planner-msg:header instead.")
  (header m))

(cl:ensure-generic-function 'is_free_nav-val :lambda-list '(m))
(cl:defmethod is_free_nav-val ((m <RouteGoal>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader airfar_planner-msg:is_free_nav-val is deprecated.  Use airfar_planner-msg:is_free_nav instead.")
  (is_free_nav m))

(cl:ensure-generic-function 'position-val :lambda-list '(m))
(cl:defmethod position-val ((m <RouteGoal>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader airfar_planner-msg:position-val is deprecated.  Use airfar_planner-msg:position instead.")
  (position m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <RouteGoal>) ostream)
  "Serializes a message object of type '<RouteGoal>"
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'header) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'is_free_nav) 1 0)) ostream)
  (roslisp-msg-protocol:serialize (cl:slot-value msg 'position) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <RouteGoal>) istream)
  "Deserializes a message object of type '<RouteGoal>"
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'header) istream)
    (cl:setf (cl:slot-value msg 'is_free_nav) (cl:not (cl:zerop (cl:read-byte istream))))
  (roslisp-msg-protocol:deserialize (cl:slot-value msg 'position) istream)
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<RouteGoal>)))
  "Returns string type for a message object of type '<RouteGoal>"
  "airfar_planner/RouteGoal")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'RouteGoal)))
  "Returns string type for a message object of type 'RouteGoal"
  "airfar_planner/RouteGoal")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<RouteGoal>)))
  "Returns md5sum for a message object of type '<RouteGoal>"
  "8de8bd5dc3a4ef0c10b742394fe62e95")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'RouteGoal)))
  "Returns md5sum for a message object of type 'RouteGoal"
  "8de8bd5dc3a4ef0c10b742394fe62e95")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<RouteGoal>)))
  "Returns full string definition for message of type '<RouteGoal>"
  (cl:format cl:nil "Header header~%bool is_free_nav~%geometry_msgs/Point position~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%================================================================================~%MSG: geometry_msgs/Point~%# This contains the position of a point in free space~%float64 x~%float64 y~%float64 z~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'RouteGoal)))
  "Returns full string definition for message of type 'RouteGoal"
  (cl:format cl:nil "Header header~%bool is_free_nav~%geometry_msgs/Point position~%================================================================================~%MSG: std_msgs/Header~%# Standard metadata for higher-level stamped data types.~%# This is generally used to communicate timestamped data ~%# in a particular coordinate frame.~%# ~%# sequence ID: consecutively increasing ID ~%uint32 seq~%#Two-integer timestamp that is expressed as:~%# * stamp.sec: seconds (stamp_secs) since epoch (in Python the variable is called 'secs')~%# * stamp.nsec: nanoseconds since stamp_secs (in Python the variable is called 'nsecs')~%# time-handling sugar is provided by the client library~%time stamp~%#Frame this data is associated with~%string frame_id~%~%================================================================================~%MSG: geometry_msgs/Point~%# This contains the position of a point in free space~%float64 x~%float64 y~%float64 z~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <RouteGoal>))
  (cl:+ 0
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'header))
     1
     (roslisp-msg-protocol:serialization-length (cl:slot-value msg 'position))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <RouteGoal>))
  "Converts a ROS message object to a list"
  (cl:list 'RouteGoal
    (cl:cons ':header (header msg))
    (cl:cons ':is_free_nav (is_free_nav msg))
    (cl:cons ':position (position msg))
))
