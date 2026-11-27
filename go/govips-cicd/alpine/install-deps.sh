#!/bin/sh
set -euo pipefail

if [ ! -z "$USE_CN_MIRROR" ]; then
    sed -i "s/dl-cdn.alpinelinux.org/mirrors.aliyun.com/g" /etc/apk/repositories
fi

# Note: `libavif16` and `libheif1` are required for AVIF format support.
apk update
apk add --no-cache \
    git \
    ca-certificates \
    vips-dev \
    build-base \
    pkgconfig

update-ca-certificates
