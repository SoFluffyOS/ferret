# The decoding code of the Windows and Linux plugins, tested on its own.
# See decoder_test.cc for how to run it.
cmake_minimum_required(VERSION 3.14)
project(ferret_mirroring_native_test LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

set(NATIVE "${CMAKE_CURRENT_SOURCE_DIR}/..")
add_executable(decoder_test
  decoder_test.cc
  "${NATIVE}/annex_b.cc"
  "${NATIVE}/decoder_session.cc"
  "${NATIVE}/picture_store.cc"
)

if(WIN32)
  target_sources(decoder_test PRIVATE
    "${NATIVE}/windows/d3d_device.cc"
    "${NATIVE}/windows/d3d_picture_output.cc"
    "${NATIVE}/windows/media_foundation_backend.cc"
    "${NATIVE}/windows/windows_backends.cc"
    "${NATIVE}/../windows/main_thread.cpp"
  )
  target_compile_definitions(decoder_test PRIVATE NOMINMAX UNICODE _UNICODE
    _CRT_SECURE_NO_WARNINGS)
  target_link_libraries(decoder_test PRIVATE ole32 mfuuid d3d11 dxgi)
  target_compile_options(decoder_test PRIVATE /W4 /WX /wd4100)
else()
  find_package(PkgConfig REQUIRED)
  pkg_check_modules(GLIB REQUIRED IMPORTED_TARGET glib-2.0)
  find_package(Threads REQUIRED)
  target_sources(decoder_test PRIVATE
    "${NATIVE}/linux/dmabuf_picture_output.cc"
    "${NATIVE}/linux/gbm_buffers.cc"
    "${NATIVE}/linux/gstreamer_backend.cc"
    "${NATIVE}/linux/libavcodec_backend.cc"
    "${NATIVE}/linux/linux_backends.cc"
  )
  target_link_libraries(decoder_test PRIVATE PkgConfig::GLIB Threads::Threads
    ${CMAKE_DL_LIBS})
  target_compile_options(decoder_test PRIVATE -Wall -Werror)
endif()
