#!/bin/sh
set -euo pipefail

if [ ! -z "$USE_CN_MIRROR" ]; then
    npm config set registry https://registry.npmmirror.com
    sed -i "s/dl-cdn.alpinelinux.org/mirrors.aliyun.com/g" /etc/apk/repositories
fi

pnpm install -g astro cf

apk update
apk add --no-cache fd zstd brotli gzip
rm -rf /var/cache/apk/*
