#!/bin/sh
set -euo pipefail

if [ ! -z "$USE_CN_MIRROR" ]; then
    npm config set registry https://registry.npmmirror.com
    sed -i "s/deb.debian.org/mirrors.aliyun.com/g" /etc/apt/sources.list.d/debian.sources
fi

pnpm install -g astro cf

apt-get update
apt-get install -y --no-install-recommends fd-find zstd brotli gzip
apt-get clean
rm -rf /var/lib/apt/lists/*
ln -s $(which fdfind) /usr/local/bin/fd
