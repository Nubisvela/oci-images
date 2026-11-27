#!/bin/sh
set -euo pipefail

pnpm install -g astro cf

apt-get update
apt-get install -y --no-install-recommends fd-find zstd brotli gzip
apt-get clean
rm -rf /var/lib/apt/lists/*
ln -s $(which fdfind) /usr/local/bin/fd
