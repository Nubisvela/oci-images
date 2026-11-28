#!/bin/sh
set -euo pipefail

# cgo-related dependencies
CGO_DEPS="g++ gcc libc6-dev make pkg-config"
# go depends on "gold" explicitly on arm64
# https://github.com/docker-library/golang/issues/570 (go depends on "gold" explicitly on arm64)
# https://github.com/golang/go/issues/22040
# ... and as of trixie, "gold" is removed from the "binutils" package:
# > WARNING: gold is being removed from binutils, and is deprecated upstream.
# (and available as "binutils-gold" which is also a virtual on bookworm so we can reasonably be explicit everywhere)
dpkgArch="$(dpkg --print-architecture)"
if [ "$dpkgArch" = 'arm64' ]; then
	CGO_DEPS="$CGO_DEPS binutils-gold"
fi

apt-get update
apt-get install -y --no-install-recommends ca-certificates tzdata curl "$CGO_DEPS"
apt-get clean
rm -rf /var/lib/apt/lists/*

mkdir -p "$GOPATH/src" "$GOPATH/bin" && chmod -R 1777 "$GOPATH"
