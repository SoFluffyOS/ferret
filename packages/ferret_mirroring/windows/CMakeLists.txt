# The Flutter tooling requires that developers have a version of Visual Studio
# installed that includes CMake 3.14 or later. You should not increase this
# version, as doing so will cause the plugin to fail to compile for some
# customers of the plugin.
cmake_minimum_required(VERSION 3.14)

set(PROJECT_NAME "ferret_mirroring")
project(${PROJECT_NAME} LANGUAGES CXX)

cmake_policy(VERSION 3.14...3.25)

# This value is used when generating builds using this plugin, so it must
# not be changed
set(PLUGIN_NAME "ferret_mirroring_plugin")

# The decoding itself is shared with Linux and tested on its own in
# ../native/test.
set(NATIVE "${CMAKE_CURRENT_SOURCE_DIR}/../native")
list(APPEND PLUGIN_SOURCES
  "messages.g.cpp"
  "messages.g.h"
  "main_thread.cpp"
  "main_thread.h"
  "ferret_mirroring_plugin.cpp"
  "ferret_mirroring_plugin.h"
  "${NATIVE}/annex_b.cc"
  "${NATIVE}/decoder_session.cc"
  "${NATIVE}/picture_store.cc"
  "${NATIVE}/windows/d3d_device.cc"
  "${NATIVE}/windows/d3d_device.h"
  "${NATIVE}/windows/d3d_picture_output.cc"
  "${NATIVE}/windows/d3d_picture_output.h"
  "${NATIVE}/windows/media_foundation_backend.cc"
  "${NATIVE}/windows/windows_backends.cc"
)

add_library(${PLUGIN_NAME} SHARED
  "include/ferret_mirroring/ferret_mirroring_plugin_c_api.h"
  "ferret_mirroring_plugin_c_api.cpp"
  ${PLUGIN_SOURCES}
)

apply_standard_settings(${PLUGIN_NAME})

set_target_properties(${PLUGIN_NAME} PROPERTIES
  CXX_VISIBILITY_PRESET hidden)
target_compile_definitions(${PLUGIN_NAME} PRIVATE FLUTTER_PLUGIN_IMPL)

target_include_directories(${PLUGIN_NAME} INTERFACE
  "${CMAKE_CURRENT_SOURCE_DIR}/include")
# mfplat.dll is loaded while Ferret runs (Windows N editions lack it);
# mfuuid only holds Media Foundation's GUIDs.
target_link_libraries(${PLUGIN_NAME} PRIVATE flutter flutter_wrapper_plugin
  ole32 mfuuid windowscodecs d3d11 dxgi sofluffy_texture_plugin)

set(ferret_mirroring_bundled_libraries
  ""
  PARENT_SCOPE
)
