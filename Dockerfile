# Base image optimized for deterministic PyTorch execution on GPUs
FROM nvidia/cuda:12.1.1-runtime-ubuntu22.04

# Set non-interactive timezone and locale
ENV DEBIAN_FRONTEND=noninteractive
ENV PYTHONUNBUFFERED=1

# Install system dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \
    python3.10 \
    python3-pip \
    git \
    && rm -rf /var/lib/apt/lists/*

# Set working directory
WORKDIR /app

# Upgrade pip to ensure deterministic dependency resolution
RUN python3 -m pip install --no-cache-dir --upgrade pip==23.3.1

# ---------------------------------------------------------
# CRITICAL DEPENDENCIES: MITIGATING TEMPORAL DIVERGENCE
# ---------------------------------------------------------
# Note: Torch and Transformers versions are STRICTLY pinned. 
# Minor version mismatches across execution nodes cause graph 
# instability and break the deterministic state of the agents.
# DO NOT update these without validating the global seed logic.
# ---------------------------------------------------------

RUN python3 -m pip install --no-cache-dir \
    torch==2.1.2 \
    torchvision==0.16.2 \
    torchaudio==2.1.2 \
    --index-url https://download.pytorch.org/whl/cu121

RUN python3 -m pip install --no-cache-dir \
    transformers==4.38.2 \
    accelerate==0.27.2 \
    datasets==2.18.0 \
    bitsandbytes==0.42.0

# Install psychometric and data analysis tools
RUN python3 -m pip install --no-cache-dir \
    numpy==1.26.4 \
    pandas==2.2.1 \
    scipy==1.12.0 \
    scikit-learn==1.4.1.post1

# Copy project files (Source code pending sanitization for release)
COPY . /app/

# Set the default command (Placeholder for the evaluator pipeline)
CMD ["python3", "-m", "bash"]