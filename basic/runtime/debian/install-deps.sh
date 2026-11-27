#!/bin/sh
set -euo pipefail

apt-get update
apt-get install -y --no-install-recommends tini ca-certificates tzdata curl
apt-get clean
rm -rf /var/lib/apt/lists/*

update-ca-certificates
