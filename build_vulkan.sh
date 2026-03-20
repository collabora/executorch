#!/usr/bin/env bash

# Based on docs/source/backends/vulkan/tutorials/etvk-llama-tutorial.md

# Build executorch
executorch_cmake_options=(
    -S .
    -G Ninja
    -B build-vulkan
    -D CMAKE_INSTALL_PREFIX=build-vulkan
    -D PYTHON_EXECUTABLE=python
    -D CMAKE_BUILD_TYPE=Release
    -D EXECUTORCH_PAL_DEFAULT=posix
    -D EXECUTORCH_BUILD_EXTENSION_NAMED_DATA_MAP=ON
    -D EXECUTORCH_BUILD_VULKAN=ON
    -D EXECUTORCH_BUILD_TESTS=OFF

    # Options that tutorial did not set (and are required)
    -D EXECUTORCH_BUILD_EXTENSION_LLM_RUNNER=ON
    -D EXECUTORCH_BUILD_EXTENSION_LLM=ON
    -D EXECUTORCH_BUILD_KERNELS_QUANTIZED=ON
    -D EXECUTORCH_BUILD_EXTENSION_MODULE=ON
    -D EXECUTORCH_BUILD_EXTENSION_TENSOR=ON

    # stuff from llm preset we have not set yetpac
    -D EXECUTORCH_BUILD_EXTENSION_ASR_RUNNER=ON
    -D EXECUTORCH_BUILD_EXTENSION_DATA_LOADER=ON
    -D EXECUTORCH_BUILD_EXTENSION_FLAT_TENSOR=ON
    -D EXECUTORCH_BUILD_KERNELS_OPTIMIZED=ON
    -D EXECUTORCH_BUILD_XNNPACK=ON
    -D EXECUTORCH_BUILD_KERNELS_LLM=ON

    # Only arm??
    # -D EXECUTORCH_BUILD_KERNELS_TORCHAO=ON
)
cmake "${executorch_cmake_options[@]}"
cmake --build build-vulkan -j48 --target install --config Release

# Build llama sample
llam_sample_cmake_options=(
    -S examples/models/llama
    -D CMAKE_INSTALL_PREFIX=build-vulkan
    -D EXECUTORCH_ENABLE_LOGGING=ON
    -D CMAKE_BUILD_TYPE=Release
    -D PYTHON_EXECUTABLE=python
    -B build-vulkan/examples/models/llama
)
cmake "${llam_sample_cmake_options[@]}"
cmake --build build-vulkan/examples/models/llama -j48 --config Release