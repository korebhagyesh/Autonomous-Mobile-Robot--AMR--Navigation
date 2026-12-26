#!/usr/bin/env bash
set -euo pipefail

nav_goal() {
    local result
    echo "Navigating to X=$1, Y=$2"

    result=$(ros2 action send_goal /navigate_to_pose nav2_msgs/action/NavigateToPose \
    "{pose: {header: {frame_id: map}, pose: {position: {x: $1, y: $2, z: 0.0}, orientation: {z: $3, w: $4}}}}")

    echo "$result"
    echo "$result" | grep -q "Goal finished with status: SUCCEEDED"
}

nav_goal -2.75 0.80 0.0 1.0 &&
nav_goal 3.80 0.00 1.0 0.0 &&
nav_goal 0.00 0.00 1.0 0.0 &&
echo "WAREHOUSE MISSION COMPLETED SUCCESSFULLY"
