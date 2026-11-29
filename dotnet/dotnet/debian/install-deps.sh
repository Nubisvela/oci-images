#!/bin/sh
set -euo pipefail

# see: https://learn.microsoft.com/en-us/dotnet/core/install/linux-debian?tabs=dotnet10#dependencies
apt-get update
apt-get install -y --no-install-recommends  \
    libc6 \
    libgcc-s1 \
    libgssapi-krb5-2 \
    libicu76 libicu-dev \
    libssl3t64 \
    libstdc++6 \
    tzdata \
    curl \
    ca-certificates
apt-get clean
rm -rf /var/lib/apt/lists/*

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
