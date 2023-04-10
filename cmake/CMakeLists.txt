# cmake (2023-04). Links the prebuilt rust .so
# produced by build-rust.sh (cargo ndk). No rust
# compilation here: cargo owns the rust build,
# cmake only packages the artifact for gradle.

cmake_minimum_required(VERSION 3.22.1)
project(ndktemplate CXX)

set(RUST_LIB ${CMAKE_SOURCE_DIR}/../app/src/main/jniLibs)

add_library(rustcore SHARED IMPORTED)
set_target_properties(rustcore PROPERTIES
    IMPORTED_LOCATION
    ${RUST_LIB}/${ANDROID_ABI}/libkrusty.so)

add_library(bridge SHARED
    ${CMAKE_SOURCE_DIR}/../app/src/main/cpp/bridge.cc)
target_link_libraries(bridge rustcore log)
