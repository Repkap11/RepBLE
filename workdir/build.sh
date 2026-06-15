#!/bin/bash
set -e

source /zephyrproject/zephyr/zephyr-env.sh
set -x
west build -b stm32n6570_dk/stm32n657xx --sysbuild st1_pro "$@"