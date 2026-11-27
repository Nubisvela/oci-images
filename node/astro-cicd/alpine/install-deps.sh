#!/bin/sh
set -euo pipefail

pnpm install -g astro cf

apk update
apk add --no-cache fd zstd brotli gzip
rm -rf /var/cache/apk/*
