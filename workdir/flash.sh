#!/bin/bash
set -e

source /zephyrproject/zephyr/zephyr-env.sh
set -x


#nrfutil device list
west flash --runner uf2
#  --board-id Seeed_XIAO_nRF52840_Sense