#!/bin/sh
set -euo pipefail

# see: https://learn.microsoft.com/en-us/dotnet/core/install/linux-alpine?tabs=dotnet10#dependencies
apk update
apk add --no-cache \
    libgcc \
    libssl3 \
    libstdc++ \
    icu-libs icu-data-full icu-dev \
    tzdata \
    krb5 \
    bash \
    curl \
    ca-certificates
rm -rf /var/cache/apk/*

update-ca-certificates

CHANNEL=${DOTNET_VERSION%.*}
case "$TARGETARCH" in
  amd64)
      OS=linux
      ARCH=x64
      ;;
  arm64)
      OS=linux-musl
      ARCH=arm64
      ;;
  *)  echo "unsupported TARGETARCH: $TARGETARCH"; exit 1 ;;
esac

curl -fsSL -o /usr/local/bin/dotnet-install.sh https://dot.net/v1/dotnet-install.sh
chmod +x /usr/local/bin/dotnet-install.sh
/usr/local/bin/dotnet-install.sh \
    --channel "$CHANNEL" \
    --install-dir /root/.dotnet/ \
    --architecture "$ARCH" \
    --os "$OS" \
    --no-path
chmod +x /root/.dotnet/dotnet
