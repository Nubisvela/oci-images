#!/bin/sh
set -euo pipefail

apk update
apk add --no-cache ca-certificates tzdata curl bash
rm -rf /var/cache/apk/*

update-ca-certificates

curl -fsSL https://dl.dagger.io/dagger/install.sh | DAGGER_VERSION=$DAGGER_VERSION BIN_DIR=/usr/local/bin sh
