# The Flutter tooling requires that developers have CMake 3.10 or later
# installed. You should not increase this version, as doing so will cause
# the plugin to fail to compile for some customers of the plugin.
cmake_minimum_required(VERSION 3.10)

set(PROJECT_NAME "ferret_mirroring")
project(${PROJECT_NAME} LANGUAGES CXX)

# This value is used when generating builds using this plugin, so it must
# not be changed.
set(PLUGIN_NAME "ferret_mirroring_plugin")

# The decoding itself is shared with Windows and tested on its own in
# ../native/test. GStreamer and libavcodec are the system's, loaded while
# Ferret runs: building needs neither.
set(NATIVE "${CMAKE_CURRENT_SOURCE_DIR}/../native")
list(APPEND PLUGIN_SOURCES
  "messages.g.cc"
  "ferret_mirroring_plugin.cc"
  "${NATIVE}/annex_b.cc"
  "${NATIVE}/decoder_session.cc"
  "${NATIVE}/picture_store.cc"
  "${NATIVE}/linux/dmabuf_picture_output.cc"
  "${NATIVE}/linux/gbm_buffers.cc"
  "${NATIVE}/linux/gstreamer_backend.cc"
  "${NATIVE}/linux/libavcodec_backend.cc"
  "${NATIVE}/linux/linux_backends.cc"
)

add_library(${PLUGIN_NAME} SHARED
  ${PLUGIN_SOURCES}
)

apply_standard_settings(${PLUGIN_NAME})

set_target_properties(${PLUGIN_NAME} PROPERTIES
  CXX_VISIBILITY_PRESET hidden)
target_compile_definitions(${PLUGIN_NAME} PRIVATE FLUTTER_PLUGIN_IMPL)

target_include_directories(${PLUGIN_NAME} INTERFACE
  "${CMAKE_CURRENT_SOURCE_DIR}/include")
find_package(Threads REQUIRED)
target_link_libraries(${PLUGIN_NAME} PRIVATE flutter PkgConfig::GTK
  Threads::Threads ${CMAKE_DL_LIBS} sofluffy_texture_plugin)

set(ferret_mirroring_bundled_libraries
  ""
  PARENT_SCOPE
)
