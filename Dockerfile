FROM runpod/worker-comfyui:5.10.0-base

ENV DEBIAN_FRONTEND=noninteractive \
    PIP_NO_CACHE_DIR=1

ARG CHECKPOINT_FILENAME=juggernautXL_ragnarokBy.safetensors
ARG CHECKPOINT_URL=

RUN apt-get update && apt-get install -y --no-install-recommends \
    wget \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

RUN mkdir -p /comfyui/models/checkpoints

RUN if [ -n "$CHECKPOINT_URL" ]; then \
      wget -q --show-progress -O "/comfyui/models/checkpoints/${CHECKPOINT_FILENAME}" "$CHECKPOINT_URL"; \
    else \
      echo "Set CHECKPOINT_URL to a direct .safetensors download URL" && exit 1; \
    fi
