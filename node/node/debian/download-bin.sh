#!/bin/sh
set -euo pipefail

# Install dependencies
apt-get update
apt-get install -y --no-install-recommends ca-certificates gnupg curl

# Download tarball and shasums
case "$TARGETARCH" in
    amd64)
        ARCH="x64"
        ;;
    arm64)
        ARCH="arm64"
        ;;
    *)  echo "unsupported TARGETARCH: $TARGETARCH"; exit 1 ;;
esac
TARBALL="node-v$NODE_VERSION-linux-$ARCH-musl.tar.gz"
SHASUMS="SHASUMS256.txt"
curl -fsSLO --compressed "https://nodejs.org/dist/v$NODE_VERSION/$TARBALL"
curl -fsSLO --compressed "https://nodejs.org/dist/v$NODE_VERSION/$SHASUMS"

# SHA 256 check
grep " $TARBALL\$" "$SHASUMS" | sha256sum -c -

# Extract Node.js files
mkdir -p /out/usr/local
tar -xzf "$TARBALL" -C /out/usr/local --strip-components=1 --no-same-owner

# Clean up
rm -rf "$GNUPGHOME" "$TARBALL" "$SHASUMS"
