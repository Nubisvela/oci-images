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
      JQ_BIN=jq-linux-amd64
      YQ_BIN=yq_linux_amd64
      RG_TARBALL=ripgrep-${RG_VER}-x86_64-unknown-linux-musl.tar.gz
      FD_TARBALL=fd-v${FD_VER}-x86_64-unknown-linux-musl.tar.gz
      ;;
  arm64)
      OS=linux-musl
      ARCH=arm64
      JQ_BIN=jq-linux-arm64
      YQ_BIN=yq_linux_arm64
      RG_TARBALL=ripgrep-${RG_VER}-aarch64-unknown-linux-musl.tar.gz
      FD_TARBALL=fd-v${FD_VER}-aarch64-unknown-linux-musl.tar.gz
      ;;
  *)  echo "unsupported TARGETARCH: $TARGETARCH"; exit 1 ;;
esac

curl -fsSL -o dotnet-install.sh https://dot.net/v1/dotnet-install.sh
chmod +x dotnet-install.sh
./dotnet-install.sh \
    --channel "$CHANNEL" \
    --install-dir /root/.dotnet/ \
    --architecture "$ARCH" \
    --os "$OS" \
    --no-path
chmod +x /root/.dotnet/dotnet

curl -fsSL -o /usr/local/bin/jq \
  "https://github.com/jqlang/jq/releases/download/jq-${JQ_VER}/${JQ_BIN}"
chmod 0755 /usr/local/bin/jq

curl -fsSL -o /usr/local/bin/yq \
  "https://github.com/mikefarah/yq/releases/download/v${YQ_VER}/${YQ_BIN}"
chmod 0755 /usr/local/bin/yq

mkdir -p /tmp/ripgrep
curl -fsSL -o /tmp/ripgrep.tar.gz \
  "https://github.com/BurntSushi/ripgrep/releases/download/${RG_VER}/${RG_TARBALL}"
tar -xzf /tmp/ripgrep.tar.gz -C /tmp/ripgrep --strip-components=1
mv /tmp/ripgrep/rg /usr/local/bin
chmod 0755 /usr/local/bin/rg
rm -rf /tmp/ripgrep /tmp/ripgrep.tar.gz

mkdir -p /tmp/fd
curl -fsSL -o /tmp/fd.tar.gz \
  "https://github.com/sharkdp/fd/releases/download/v${FD_VER}/${FD_TARBALL}"
tar -xzf /tmp/fd.tar.gz -C /tmp/fd --strip-components=1
mv /tmp/fd/fd /usr/local/bin
chmod 0755 /usr/local/bin/fd
rm -rf /tmp/fd /tmp/fd.tar.gz
