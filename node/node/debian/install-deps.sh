#!/bin/sh
set -euo pipefail

groupadd --gid 1000 node
useradd --uid 1000 --gid node --shell /bin/bash --create-home node

apt-get update
apt-get install -y --no-install-recommends ca-certificates tzdata curl
apt-get clean
rm -rf /var/lib/apt/lists/*

update-ca-certificates
