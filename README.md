# ros2_control_cmake

[![License](https://img.shields.io/badge/License-Apache%202.0-blue.svg)](https://opensource.org/licenses/Apache-2.0)

This package provides CMake macros and is a part of the ros2_control framework.
For more, please check the [documentation](https://control.ros.org/).

## Usage
Add it as build dependency in your `package.xml`

```xml
<build_depend>ros2_control_cmake</build_depend>
```

and add the provided macros to the `CMakeLists.txt` file

```cmake
find_package(ros2_control_cmake REQUIRED)
set_compiler_options()
export_windows_symbols()
```

`set_compiler_options()` selects C99 and C++20 (unless `CMAKE_C_STANDARD`/`CMAKE_CXX_STANDARD` are already set; C++17 for GCC/Clang without C++20 support) for every compiler, MSVC included, and enables strict warnings for GCC and Clang.

## Build status

| Distribution | Repository Link | Build Status |
|--------------|-----------------|--------------|
| Humble      |  | not created yet |
| Jazzy     | [jazzy](https://github.com/ros-controls/ros2_control_cmake/tree/master) | [![Jazzy Build](https://github.com/ros-controls/ros2_control_cmake/actions/workflows/jazzy-build.yml/badge.svg?branch=jazzy)](https://github.com/ros-controls/ros2_control_cmake/actions/workflows/jazzy-build.yml) |
| Lyrical     | [master](https://github.com/ros-controls/ros2_control_cmake/tree/master) | see below |
| Rolling     | [master](https://github.com/ros-controls/ros2_control_cmake/tree/master) | [![Rolling Build](https://github.com/ros-controls/ros2_control_cmake/actions/workflows/rolling-build.yml/badge.svg?branch=master)](https://github.com/ros-controls/ros2_control_cmake/actions/workflows/rolling-build.yml) |
