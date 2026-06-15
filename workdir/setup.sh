#!/bin/bash
set -x
set -e

echo SETUP

# echo
# pwd
# ls
# echo

west init ../zephyrproject || true

cd ../zephyrproject
west update