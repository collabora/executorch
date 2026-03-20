#!/usr/bin/env bash

HUB_CACHE=$HOME/.cache/huggingface/hub
PTE_OUT_DIR=$(realpath .)/models/pte

mkdir -p .

LLM_NAME=Llama3.2
LLM_SIZE=1B
LLM_SUFFIX="-Instruct"
QUANT=8da4w
BACKEND=vulkan
GROUP_SIZE=64
CONTEXT_LENGTH=2048
OUTPUT_PATH=$PTE_OUT_DIR/${LLM_NAME}-${LLM_SIZE}${LLM_SUFFIX}_${BACKEND}_${QUANT}_g${GROUP_SIZE}_c${CONTEXT_LENGTH}.pte

CHECKPOINT_PATH=${HUB_CACHE}/models--meta-llama--Llama-3.2-1B-Instruct/snapshots/9213176726f574b556790deb65791e0c5aa438b6/original/consolidated.00.pth
PARAMS_PATH=${HUB_CACHE}/models--meta-llama--Llama-3.2-1B-Instruct/snapshots/9213176726f574b556790deb65791e0c5aa438b6/original/params.json

META_DATA='{"append_eos_to_prompt": 0, "get_bos_id":128000, "get_eos_ids":[128009, 128001]}'

# Based on docs/source/backends/vulkan/tutorials/etvk-llama-tutorial.md
python_options=(
    -m examples.models.llama.export_llama
    -c ${CHECKPOINT_PATH}
    -p ${PARAMS_PATH}
    -d fp32
    --vulkan
    -qmode ${QUANT}
    -G ${GROUP_SIZE}
    --max_seq_length ${CONTEXT_LENGTH}
    --max_context_length ${CONTEXT_LENGTH}
    -kv
    --use_sdpa_with_kv_cache
    --metadata "${META_DATA}"
    --model "llama3_2"
    --output_name ${OUTPUT_PATH}
)
python "${python_options[@]}"

echo "Exported pte to ${OUTPUT_PATH}"