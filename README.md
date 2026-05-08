# Onboard Code for Orin NX

## 文件结构

* `shfiles`: 脚本文件目录
  * `land.sh`: 发布自动降落指令
  * `LIinit.sh`: mavros与livox driver2
  * `liopx4.sh`: 连接飞控，雷达，启动fast-lio SLAM
  * `record.sh`: 开始rosbag包的录制
  * `sys.sh`: CPU与RAM满频率运行，开启jetson_clock  
  * `takeoff.sh`: 发布自动起飞指令

* `src`: 功能包目录
  * `auto_mission`: 自动任务相关节点
  * `diff_planner`: 
    * `drone_detect`: 集群时检测其他drone
    * `path_searching`: 路径搜索
    * `plan_env`: 地图环境构建
    * `plan_manage`: 规划管理主入口
    * `swarm_bridge`: 集群通信桥接
    * `traj_opt`: GCOPTER轨迹优化
    * `traj_utils`: 轨迹工具与消息定义
  * `LiDAR_IMU_Init`: LiDAR-IMU外参标定
  * `livox_ros_driver2`: 雷达与ROS通信驱动包
  * `planner`:  ego-swarm-planner
  * `realflight`
    * `FAST_LIO`: 状态估计
    * `px4ctrl`: 控制器
      * `src`
        * `controller.h/cpp`: 几何构造旋转误差，四元数表示姿态
        * `px4ctrl_node`: px4ctrl节点主入口
        * **`PX4CtrlFSM.h/cpp`: 状态机**
        * `PX4CtrlParam.h/cpp`: 参数处理
        * **`mpc_controller.cpp/h`**: on-manifold MPC，已测试2m/s轨迹跟踪，悬停与起降待优化 
  * `uav_simulator`: 仿真
  * `user_command`: 用户任务命令模块
    * `multipoint`: 多点任务执行
  * `utils`: 通用类
