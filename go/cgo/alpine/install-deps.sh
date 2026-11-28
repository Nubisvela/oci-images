#!/bin/sh
set -euo pipefail

# cgo-related dependencies
CGO_DEPS="g++ gcc musl-dev make pkgconf"
# go depends on "gold" explicitly on arm64
# https://github.com/docker-library/golang/issues/570 (go depends on "gold" explicitly on arm64)
# https://github.com/golang/go/issues/22040
# ... and as of alpine, "gold" is removed from the "binutils" package:
# > WARNING: gold is being removed from binutils, and is deprecated upstream.
# (and available as "binutils-gold" which is also a virtual on bookworm so we can reasonably be explicit everywhere)
if [ "$TARGETARCH" = 'arm64' ]; then
	CGO_DEPS="$CGO_DEPS binutils-gold"
fi

apk update
apk add --no-cache ca-certificates tzdata curl bash "$CGO_DEPS"
rm -rf /var/cache/apk/*

mkdir -p "$GOPATH/src" "$GOPATH/bin" && chmod -R 1777 "$GOPATH"
