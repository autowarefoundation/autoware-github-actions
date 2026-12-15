# Copyright 2026 The Autoware Contributors
# SPDX-License-Identifier: Apache-2.0

cmake_minimum_required(VERSION 3.14)
project(coverage_fixture)

find_package(ament_cmake REQUIRED)

if(BUILD_TESTING)
  find_package(ament_cmake_gtest REQUIRED)
  ament_add_gtest(coverage_test coverage.cpp)
endif()

ament_package()
