# The capture filter's tests, on their own: no Flutter and no Windows
# calls, so they run on any computer. From this folder:
#   cmake -S . -B build && cmake --build build && ctest --test-dir build
cmake_minimum_required(VERSION 3.14)
project(capture_filter_test LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

include(FetchContent)
FetchContent_Declare(
  googletest
  URL https://github.com/google/googletest/archive/refs/tags/v1.15.2.zip
  DOWNLOAD_EXTRACT_TIMESTAMP TRUE
)
set(gtest_force_shared_crt ON CACHE BOOL "" FORCE)
set(INSTALL_GTEST OFF CACHE BOOL "" FORCE)
FetchContent_MakeAvailable(googletest)

enable_testing()
add_executable(capture_filter_test
  capture_filter_test.cpp
  ../../capture_filter.cpp
)
target_include_directories(capture_filter_test PRIVATE ../..)
target_link_libraries(capture_filter_test PRIVATE gtest_main)
include(GoogleTest)
gtest_discover_tests(capture_filter_test)
