#!/bin/bash
set -x
set -e

echo SETUP

# echo
# pwd
# ls
# echo

cd /zephyrproject
west init -l west-manifest || true
west update