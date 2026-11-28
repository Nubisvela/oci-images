#!/bin/sh
set -euo pipefail

# Note: `libavif16` and `libheif1` are required for AVIF format support.
apk update
apk add --no-cache \
    vips \
    libavif \
    libheif
rm -rf /var/cache/apk/*
