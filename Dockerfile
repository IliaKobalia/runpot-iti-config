FROM runpod/worker-comfyui:5.10.0-base

ENV DEBIAN_FRONTEND=noninteractive \
    PIP_NO_CACHE_DIR=1

RUN apt-get update && apt-get install -y --no-install-recommends \
    wget \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

RUN mkdir -p /comfyui/models/checkpoints

RUN wget -q --show-progress \
    -O /comfyui/models/checkpoints/Juggernaut-XL_v9_RunDiffusionPhoto_v2.safetensors \
    "https://huggingface.co/RunDiffusion/Juggernaut-XL-v9/resolve/main/Juggernaut-XL_v9_RunDiffusionPhoto_v2.safetensors"
