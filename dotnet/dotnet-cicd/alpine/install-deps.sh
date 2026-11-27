#!/bin/sh
set -euo pipefail

if [ ! -z "$USE_CN_MIRROR" ]; then
    sed -i "s/dl-cdn.alpinelinux.org/mirrors.aliyun.com/g" /etc/apk/repositories
fi

# see: https://learn.microsoft.com/en-us/dotnet/core/install/linux-alpine?tabs=dotnet10#dependencies
apk update
apk add --no-cache \
    libgcc \
    libssl3 \
    libstdc++ \
    icu-libs icu-data-full icu-dev \
    tzdata \
    krb5
rm -rf /var/cache/apk/*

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
