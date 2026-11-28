#!/bin/sh
set -euo pipefail

apt-get update
apt-get install -y --no-install-recommends libvips-dev build-essential pkg-config
apt-get clean
rm -rf /var/lib/apt/lists/*

update-ca-certificates
