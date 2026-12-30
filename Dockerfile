FROM runpod/worker-comfyui:5.10.0-base

ENV DEBIAN_FRONTEND=noninteractive \
    PIP_NO_CACHE_DIR=1

RUN apt-get update && apt-get install -y --no-install-recommends \
    wget \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

# Создаём нужные директории
RUN mkdir -p \
    /comfyui/models/diffusion_models \
    /comfyui/models/text_encoders \
    /comfyui/models/vae

# 1. Модель редактирования FLUX.1 Kontext (FP8, ~11.9 GB)
RUN wget -q --show-progress \
    -O /comfyui/models/diffusion_models/flux1-dev-kontext_fp8_scaled.safetensors \
    "https://huggingface.co/Comfy-Org/flux1-kontext-dev_ComfyUI/resolve/main/split_files/diffusion_models/flux1-dev-kontext_fp8_scaled.safetensors"

# 2. Текстовый энкодер CLIP-L
RUN wget -q --show-progress \
    -O /comfyui/models/text_encoders/clip_l.safetensors \
    "https://huggingface.co/comfy-org/flux_text_encoders/resolve/main/clip_l.safetensors"

# 3. Текстовый энкодер T5-XXL (FP8)
RUN wget -q --show-progress \
    -O /comfyui/models/text_encoders/t5xxl_fp8_e4m3fn_scaled.safetensors \
    "https://huggingface.co/comfy-org/flux_text_encoders/resolve/main/t5xxl_fp8_e4m3fn_scaled.safetensors"

# 4. VAE для FLUX
RUN wget -q --show-progress \
    -O /comfyui/models/vae/ae.safetensors \
    "https://huggingface.co/Comfy-Org/Lumina_Image_2.0_Repackaged/resolve/main/split_files/vae/ae.safetensors"
