#!/bin/sh
set -euo pipefail

if [ ! -z "$USE_CN_MIRROR" ]; then
    npm config set registry https://registry.npmmirror.com
    sed -i "s/deb.debian.org/mirrors.aliyun.com/g" /etc/apt/sources.list.d/debian.sources
fi

npm install -g npm@latest

apt-get update
apt-get install -y --no-install-recommends git git-lfs ca-certificates curl
apt-get clean
rm -rf /var/lib/apt/lists/*

update-ca-certificates

case "$TARGETARCH" in
  amd64)
      JQ_BIN=jq-linux-amd64
      YQ_BIN=yq_linux_amd64
      ;;
  arm64)
      JQ_BIN=jq-linux-arm64
      YQ_BIN=yq_linux_arm64
      ;;
  *)     echo "unsupported TARGETARCH: $TARGETARCH"; exit 1 ;;
esac

echo "download jq from: https://github.com/jqlang/jq/releases/download/jq-${JQ_VER}/${JQ_BIN}"
curl -fsSL -o /usr/local/bin/jq \
  "https://github.com/jqlang/jq/releases/download/jq-${JQ_VER}/${JQ_BIN}"
chmod 0755 /usr/local/bin/jq
jq --version

echo "download yq from: https://github.com/mikefarah/yq/releases/download/v${YQ_VER}/${YQ_BIN}"
curl -fsSL -o /usr/local/bin/yq \
  "https://github.com/mikefarah/yq/releases/download/v${YQ_VER}/${YQ_BIN}"
chmod 0755 /usr/local/bin/yq
yq --version
