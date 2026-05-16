
(cl:in-package :asdf)

(defsystem "airfar_planner-msg"
  :depends-on (:roslisp-msg-protocol :roslisp-utils :geometry_msgs-msg
               :std_msgs-msg
)
  :components ((:file "_package")
    (:file "NavGraph" :depends-on ("_package_NavGraph"))
    (:file "_package_NavGraph" :depends-on ("_package"))
    (:file "NavNode" :depends-on ("_package_NavNode"))
    (:file "_package_NavNode" :depends-on ("_package"))
    (:file "RouteGoal" :depends-on ("_package_RouteGoal"))
    (:file "_package_RouteGoal" :depends-on ("_package"))
    (:file "VisGraph" :depends-on ("_package_VisGraph"))
    (:file "_package_VisGraph" :depends-on ("_package"))
    (:file "VisNode" :depends-on ("_package_VisNode"))
    (:file "_package_VisNode" :depends-on ("_package"))
  ))