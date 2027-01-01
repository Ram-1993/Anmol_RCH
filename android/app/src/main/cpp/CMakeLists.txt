cmake_minimum_required(VERSION 3.22.1)

project("library")

add_library(
        library
        SHARED
        library.cpp
)

# Explicit Android NDK JNI include path
target_include_directories(
        library
        PRIVATE
        "C:/Users/admin/AppData/Local/Android/Sdk/ndk/28.0.12433566/toolchains/llvm/prebuilt/windows-x86_64/sysroot/usr/include"
)

find_library(
        log-lib
        log
)

target_link_libraries(
        library
        ${log-lib}
)