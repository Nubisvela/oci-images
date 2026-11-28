#!/bin/sh
set -euo pipefail

ln -s /usr/local/bin/node /usr/local/bin/nodejs

groupadd --gid 1000 node
useradd --uid 1000 --gid node --shell /bin/bash --create-home node

apt-get update
apt-get install -y --no-install-recommends dirmngr libatomic1 ca-certificates tzdata curl
apt-get clean
rm -rf /var/lib/apt/lists/*

update-ca-certificates

npm install -g npm@latest
