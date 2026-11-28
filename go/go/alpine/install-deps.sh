#!/bin/sh
set -euo pipefail

apk update
apk add --no-cache ca-certificates tzdata curl bash
rm -rf /var/cache/apk/*

mkdir -p "$GOPATH/src" "$GOPATH/bin" && chmod -R 1777 "$GOPATH"
