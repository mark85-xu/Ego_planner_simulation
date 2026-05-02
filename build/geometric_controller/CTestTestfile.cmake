# CMake generated Testfile for 
# Source directory: /home/lhxusang/catkin_ws/src/OpenDrone/controller/geometric_controller
# Build directory: /home/lhxusang/catkin_ws/build/geometric_controller
# 
# This file includes the relevant testing commands required for 
# testing this directory and lists subdirectories to be tested as well.
add_test(_ctest_geometric_controller_gtest_geometric_controller-test "/home/lhxusang/catkin_ws/build/geometric_controller/catkin_generated/env_cached.sh" "/usr/bin/python3" "/opt/ros/noetic/share/catkin/cmake/test/run_tests.py" "/home/lhxusang/catkin_ws/build/geometric_controller/test_results/geometric_controller/gtest-geometric_controller-test.xml" "--return-code" "/home/lhxusang/catkin_ws/devel/.private/geometric_controller/lib/geometric_controller/geometric_controller-test --gtest_output=xml:/home/lhxusang/catkin_ws/build/geometric_controller/test_results/geometric_controller/gtest-geometric_controller-test.xml")
set_tests_properties(_ctest_geometric_controller_gtest_geometric_controller-test PROPERTIES  _BACKTRACE_TRIPLES "/opt/ros/noetic/share/catkin/cmake/test/tests.cmake;160;add_test;/opt/ros/noetic/share/catkin/cmake/test/gtest.cmake;98;catkin_run_tests_target;/opt/ros/noetic/share/catkin/cmake/test/gtest.cmake;37;_catkin_add_google_test;/home/lhxusang/catkin_ws/src/OpenDrone/controller/geometric_controller/CMakeLists.txt;68;catkin_add_gtest;/home/lhxusang/catkin_ws/src/OpenDrone/controller/geometric_controller/CMakeLists.txt;0;")
subdirs("gtest")
