# Autonomous Mobile Robot Navigation in an Industrial Warehouse

## Project Overview

A simulation-based autonomous mobile robot (AMR) developed using
ROS 2 Jazzy, Gazebo Harmonic, SLAM Toolbox and Nav2.

The robot maps an industrial warehouse, estimates its position,
detects obstacles and autonomously navigates between designated locations.

## Problem Statement

Industrial warehouses require autonomous material transportation
systems capable of navigating around storage racks and obstacles
with minimal human intervention.

## Proposed Solution

A LiDAR-equipped differential-drive mobile robot integrating
mapping, localization, path planning and autonomous motion control.

## Gazebo Warehouse Environment

![Gazebo Warehouse Environment](docs/media/warehouse_gazebo.png)

## Warehouse Map

![Warehouse Map](docs/media/warehouse_map.png)

## Demonstration

[Watch the autonomous warehouse navigation mission](docs/media/warehouse_navigation_demo.mp4)

## Features

- Custom differential-drive robot using URDF and SDF
- Simulated 12 x 10 m industrial warehouse
- 360-degree LiDAR sensor
- ROS 2 and Gazebo integration
- LiDAR-based reactive obstacle detection and stopping
- Differential-drive odometry calibration
- SLAM-based occupancy grid mapping
- AMCL localization
- Nav2 path planning and motion control
- Automated multi-goal warehouse navigation
- RViz visualization

## System Architecture

Gazebo Simulation
        |
ROS 2 Bridge
        |
LiDAR + Odometry + TF
        |
SLAM Toolbox / AMCL
        |
Nav2 Planner and Controller
        |
Velocity Commands
        |
Differential Drive Robot

## Technologies

- ROS 2 Jazzy
- Ubuntu 24.04 / WSL2
- Gazebo Harmonic
- Python
- URDF and SDF
- SLAM Toolbox
- Nav2
- RViz2
- Git and GitHub

## Configuration

| Parameter | Value |
|---|---|
| Warehouse dimensions | 12 x 10 m |
| LiDAR field of view | 360 degrees |
| Maximum LiDAR range | 8 m |
| Wheel radius | 0.05 m |
| Calibrated wheel separation | 0.271 m |
| Map resolution | 0.05 m/pixel |
| Saved map dimensions | 243 x 203 pixels |
| Configured maximum linear velocity | 0.40 m/s |
| Configured maximum angular velocity | 0.60 rad/s |

## Build and Run

Prerequisites: ROS 2 Jazzy, Gazebo Harmonic, ros_gz,
SLAM Toolbox, Nav2 and RViz2.

Build the workspace:

    source /opt/ros/jazzy/setup.bash
    colcon build --symlink-install
    source install/setup.bash

Launch the autonomous navigation system:

    ros2 launch amr_basics warehouse_navigation.launch.py

In a separate terminal, execute the automated mission:

    source /opt/ros/jazzy/setup.bash
    source install/setup.bash
    bash scripts/run_warehouse_mission.sh

## Automated Warehouse Mission

1. Navigate from the initial position to Rack A.
2. Travel towards the pallet obstacles.
3. Turn around.
4. Return autonomously to the warehouse centre.

## Validation Results

| Test | Result |
|---|---|
| Differential-drive motion | Passed |
| LiDAR visualization | Passed |
| Reactive obstacle stopping | Passed |
| Odometry calibration | Completed |
| Warehouse SLAM mapping | Passed |
| Map saving and loading | Passed |
| AMCL localization | Operational |
| Nav2 single-goal navigation | Passed |
| Automated multi-goal mission | Succeeded |
| Restart and repeat mission | Succeeded |

The final automated mission returned:

    error_code: 0
    Goal finished with status: SUCCEEDED
    WAREHOUSE MISSION COMPLETED SUCCESSFULLY

## Limitations and Future Improvements

- Validation is currently simulation-based.
- Configured velocity limits are not measured peak speeds.
- Physical robot deployment and dynamic obstacle testing
  are planned future improvements.
- Additional improvements include multi-robot coordination,
  automated docking and warehouse task scheduling.

## Research Background and References

This project implements an autonomous warehouse mobile robot
using established research-backed robotics frameworks and
probabilistic localization methods.

1. Macenski, S., et al. (2020).
   [The Marathon 2: A Navigation System](https://arxiv.org/abs/2003.00368).
   IEEE/RSJ International Conference on Intelligent Robots
   and Systems (IROS).
   - Navigation2 architecture and autonomous navigation.

2. Macenski, S., & Jambrecic, I. (2021).
   [SLAM Toolbox: SLAM for the Dynamic World](https://doi.org/10.21105/joss.02783).
   Journal of Open Source Software, 6(61), 2783.
   - LiDAR-based mapping and occupancy grid generation.

3. Fox, D., Burgard, W., Dellaert, F., & Thrun, S. (1999).
   [Monte Carlo Localization: Efficient Position Estimation for Mobile Robots](https://publications.ri.cmu.edu/monte-carlo-localization-efficient-position-estimation-for-mobile-robots).
   AAAI.
   - Probabilistic mobile robot localization.

The project is an independent simulation-based system
integration and validation exercise using these established
technologies, rather than a reproduction of the original
research experiments.

## Author

Bhagyesh Sanjay Kore

Master of Engineering - Mechatronics and Robotics

Robotics and Industrial Automation Portfolio
