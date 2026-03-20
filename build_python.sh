#!/usr/bin/env bash

cmake_options=(
    -D CMAKE_BUILD_TYPE=Debug
    -D EXECUTORCH_BUILD_COREML=OFF

    # Just build with same options as runner
    -D EXECUTORCH_BUILD_EXTENSION_NAMED_DATA_MAP=ON
    -D EXECUTORCH_BUILD_VULKAN=ON
    -D EXECUTORCH_BUILD_TESTS=OFF
    -D EXECUTORCH_BUILD_EXTENSION_LLM_RUNNER=ON
    -D EXECUTORCH_BUILD_EXTENSION_LLM=ON
    -D EXECUTORCH_BUILD_KERNELS_QUANTIZED=ON
    -D EXECUTORCH_BUILD_EXTENSION_MODULE=ON
    -D EXECUTORCH_BUILD_EXTENSION_TENSOR=ON
    -D EXECUTORCH_BUILD_EXTENSION_ASR_RUNNER=ON
    -D EXECUTORCH_BUILD_EXTENSION_DATA_LOADER=ON
    -D EXECUTORCH_BUILD_EXTENSION_FLAT_TENSOR=ON
    -D EXECUTORCH_BUILD_KERNELS_OPTIMIZED=ON
    -D EXECUTORCH_BUILD_XNNPACK=ON
    -D EXECUTORCH_BUILD_KERNELS_LLM=ON
)

export CMAKE_ARGS="${cmake_options[@]}"

echo "🌷 CMAKE_ARGS:"
echo "${CMAKE_ARGS}"

# Remove old wheels first
rm -f dist/*.whl

# pip fails for me, lets use build
python -m build --wheel --no-isolation

# Install (Fails if already installed?)
pip uninstall executorch

python -m installer ./dist/executorch-*.whl