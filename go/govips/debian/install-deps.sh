#!/bin/sh
set -euo pipefail

# Note: `libavif16` and `libheif1` are required for AVIF format support.
apt-get update
apt-get install -y --no-install-recommends \
    libvips42 \
    libheif1 \
    libavif16
apt-get clean
rm -rf /var/lib/apt/lists/*
