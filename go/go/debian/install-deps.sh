#!/bin/sh
set -euo pipefail

if [ ! -z "$USE_CN_MIRROR" ]; then
    sed -i "s/deb.debian.org/mirrors.aliyun.com/g" /etc/apt/sources.list.d/debian.sources
fi

apt-get update

apt-get install -y --no-install-recommends tini ca-certificates tzdata curl

apt-get clean

rm -rf /var/lib/apt/lists/*

update-ca-certificates
