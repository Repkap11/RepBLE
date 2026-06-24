#!/bin/bash
set -e

source /zephyrproject/zephyr/zephyr-env.sh
# set -x
pwd
# echo
# # west build -b xiao_ble/nrf52840/sense rep_ble "$@"

cd /zephyrproject/zephyr
west build -b xiao_ble/nrf52840/sense samples/hello_world -- -DCONFIG_BOOT_DELAY=5000