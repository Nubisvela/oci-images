#!/bin/sh
set -euo pipefail

if [ ! -z "$USE_CN_MIRROR" ]; then
    sed -i "s/dl-cdn.alpinelinux.org/mirrors.aliyun.com/g" /etc/apk/repositories
fi

apk update
apk add --no-cache tini ca-certificates tzdata curl bash
rm -rf /var/cache/apk/*

update-ca-certificates
