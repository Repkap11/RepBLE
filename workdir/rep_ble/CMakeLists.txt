# SPDX-License-Identifier: Apache-2.0

cmake_minimum_required(VERSION 3.20.0)
find_package(Zephyr REQUIRED HINTS $ENV{ZEPHYR_BASE})
project(workdir)

FILE(GLOB app_includes inc)
target_include_directories(app PRIVATE ${app_includes})

FILE(GLOB app_sources src/*.c)
target_sources(app PRIVATE ${app_sources})