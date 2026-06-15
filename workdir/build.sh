#!/bin/bash
set -e

source /zephyrproject/zephyr/zephyr-env.sh
set -x

pwd
echo
west build -b xiao_ble rep_zep "$@"