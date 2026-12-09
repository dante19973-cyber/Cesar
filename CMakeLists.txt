cmake_minimum_required(VERSION 3.20)

project(caesar LANGUAGES CXX)

add_library(caesar SHARED src/caesar.cpp)
target_compile_features(caesar PRIVATE cxx_std_17)
target_compile_definitions(caesar PRIVATE CAESAR_DLL_EXPORTS)
target_include_directories(caesar PUBLIC "${CMAKE_CURRENT_SOURCE_DIR}/include")
set_target_properties(caesar PROPERTIES OUTPUT_NAME "caesar")

if(MSVC)
    target_compile_options(caesar PRIVATE /W4 /permissive-)
else()
    target_compile_options(caesar PRIVATE -Wall -Wextra -Wpedantic)
endif()
