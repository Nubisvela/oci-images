#!/bin/sh
set -euo pipefail

ln -s /usr/local/bin/node /usr/local/bin/nodejs

addgroup -g 1000 node
adduser -u 1000 -G node -s /bin/sh -D node

apk update
apk add --no-cache libatomic libstdc++ ca-certificates tzdata curl bash
rm -rf /var/cache/apk/*

update-ca-certificates

npm install -g npm@latest
