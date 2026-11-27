#!/bin/sh
set -euo pipefail

if [ ! -z "$USE_CN_MIRROR" ]; then
    sed -i "s/deb.debian.org/mirrors.aliyun.com/g" /etc/apt/sources.list.d/debian.sources
fi

# Note: `libavif16` and `libheif1` are required for AVIF format support.
apt-get update
apt-get install -y --no-install-recommends \
    libvips42 \
    libheif1 \
    libavif16
apt-get clean
rm -rf /var/lib/apt/lists/*
