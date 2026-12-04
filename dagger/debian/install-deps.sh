#!/bin/sh
set -euo pipefail

apt-get update
apt-get install -y --no-install-recommends ca-certificates tzdata curl
apt-get clean
rm -rf /var/lib/apt/lists/*

update-ca-certificates

curl -fsSL https://dl.dagger.io/dagger/install.sh | DAGGER_VERSION=$DAGGER_VERSION BIN_DIR=/usr/local/bin sh
