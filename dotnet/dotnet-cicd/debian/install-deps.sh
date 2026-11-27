#!/bin/sh
set -euo pipefail

if [ ! -z "$USE_CN_MIRROR" ]; then
    sed -i "s/deb.debian.org/mirrors.aliyun.com/g" /etc/apt/sources.list.d/debian.sources
fi

# see: https://learn.microsoft.com/en-us/dotnet/core/install/linux-debian?tabs=dotnet10#dependencies
apt-get update
apt-get install -y --no-install-recommends  \
    libc6 \
    libgcc-s1 \
    libgssapi-krb5-2 \
    libicu76 libicu-dev \
    libssl3t64 \
    libstdc++6 \
    tzdata
apt-get clean
rm -rf /var/lib/apt/lists/*

CHANNEL=${VERSION%.*}
case "$TARGETARCH" in
  amd64)
      OS=linux
      ARCH=x64
      JQ_BIN=jq-linux-amd64
      YQ_BIN=yq_linux_amd64
      ;;
  arm64)
      OS=linux-musl
      ARCH=arm64
      JQ_BIN=jq-linux-arm64
      YQ_BIN=yq_linux_arm64
      ;;
  *)     echo "unsupported TARGETARCH: $TARGETARCH"; exit 1 ;;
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
dotnet --version
dotnet dev-certs https --trust

curl -fsSL -o /usr/local/bin/jq \
  "https://github.com/jqlang/jq/releases/download/jq-${JQ_VER}/${JQ_BIN}"
chmod 0755 /usr/local/bin/jq
jq --version

curl -fsSL -o /usr/local/bin/yq \
  "https://github.com/mikefarah/yq/releases/download/v${YQ_VER}/${YQ_BIN}"
chmod 0755 /usr/local/bin/yq
yq --version
