#!/usr/bin/env bash
set -e

case "${1:-run}" in
  ping)
    printf '%s\n' '{"protocol_version":"1.0","supported_tasks":["T4"],"self_trained_rl":false,"preferred_speed_mps":null}'
    ;;
  run|T4|"")
    source /opt/ros/humble/setup.bash
    source /home/ros/go1_ws/install/setup.bash
    exec python3 /opt/bezdariT4/odometry_node.py
    ;;
  check)
    source /opt/ros/humble/setup.bash
    source /home/ros/go1_ws/install/setup.bash
    cd /opt/bezdariT4
    python3 -c 'import odometry_node'
    printf '%s\n' PASS
    ;;
  *)
    exec "$@"
    ;;
esac
