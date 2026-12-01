# Copyright 2026 AIT - Austrian Institute of Technology GmbH
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#     http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.

# Run in script mode: cmake -P test_set_compiler_options.cmake
# set_compiler_options() must select the C/C++ standard for every compiler, MSVC included,
# as the code uses C++20 features (e.g. designated initializers) that MSVC rejects with C++17.

include(${CMAKE_CURRENT_LIST_DIR}/../cmake/ros2_control.cmake)

set(CMAKE_CXX_COMPILER_ID MSVC)
set_compiler_options()

if(NOT CMAKE_CXX_STANDARD EQUAL 20)
  message(FATAL_ERROR "Expected CMAKE_CXX_STANDARD 20 for MSVC, got '${CMAKE_CXX_STANDARD}'")
endif()
if(NOT CMAKE_C_STANDARD EQUAL 99)
  message(FATAL_ERROR "Expected CMAKE_C_STANDARD 99 for MSVC, got '${CMAKE_C_STANDARD}'")
endif()
if(NOT CMAKE_CXX_STANDARD_REQUIRED)
  message(FATAL_ERROR "Expected CMAKE_CXX_STANDARD_REQUIRED for MSVC")
endif()
message(STATUS "set_compiler_options: MSVC uses C++${CMAKE_CXX_STANDARD}")
