#!/bin/sh
set -euo pipefail

# Install dependencies
apk update
apk add --no-cache gnupg curl tar

# Download tarball and shasums
case "$TARGETARCH" in
    amd64)
        ARCH="x64"
        BASE_URL="https://nodejs.org/dist"
        ;;
    arm64)
        ARCH="arm64"
        BASE_URL="https://unofficial-builds.nodejs.org/download/release"
        ;;
    *)  echo "unsupported TARGETARCH: $TARGETARCH"; exit 1 ;;
esac
TARBALL="node-v$NODE_VERSION-linux-$ARCH-musl.tar.gz"
SHASUMS="SHASUMS256.txt"
curl -fsSLO --compressed "$BASE_URL/v$NODE_VERSION/$TARBALL"
curl -fsSLO --compressed "$BASE_URL/v$NODE_VERSION/$SHASUMS"

# SHA 256 check
grep " $TARBALL\$" "$SHASUMS" | sha256sum -c -

# Extract Node.js files
mkdir -p /out/usr/local
tar -xzf "$TARBALL" -C /out/usr/local --strip-components=1 --no-same-owner

# Clean up
rm -rf "$GNUPGHOME" "$TARBALL" "$SHASUMS"
