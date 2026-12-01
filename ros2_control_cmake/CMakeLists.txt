cmake_minimum_required(VERSION 3.10)
project(ros2_control_cmake)

# find dependencies
find_package(ament_cmake REQUIRED)

install(
  DIRECTORY cmake
  DESTINATION share/${PROJECT_NAME}
)

if(BUILD_TESTING)
  # script-mode test of the cmake macros, no compiler needed
  ament_add_test(test_set_compiler_options
    GENERATE_RESULT_FOR_RETURN_CODE_ZERO
    COMMAND ${CMAKE_COMMAND} -P ${CMAKE_CURRENT_SOURCE_DIR}/test/test_set_compiler_options.cmake
  )
endif()

ament_package(
  CONFIG_EXTRAS "ros2_control_cmake-extras.cmake"
)
