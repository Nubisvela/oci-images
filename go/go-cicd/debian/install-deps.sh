#!/bin/sh
set -euo pipefail

if [ ! -z "$USE_CN_MIRROR" ]; then
    sed -i "s/deb.debian.org/mirrors.aliyun.com/g" /etc/apt/sources.list.d/debian.sources
fi

go install github.com/golangci/golangci-lint/v2/cmd/golangci-lint@v2.15.0
go install golang.org/x/vuln/cmd/govulncheck@latest
go clean -cache
go clean -modcache

apt-get update
apt-get install -y --no-install-recommends git git-lfs ca-certificates curl zstd
apt-get clean
rm -rf /var/lib/apt/lists/*

update-ca-certificates

JQ_VER=1.8.2
case "$TARGETARCH" in
  amd64) JQ_BIN=jq-linux-amd64 ;;
  arm64) JQ_BIN=jq-linux-arm64 ;;
  *)     echo "unsupported TARGETARCH: $TARGETARCH"; exit 1 ;;
esac
curl -fsSL -o /usr/local/bin/jq \
  "https://github.com/jqlang/jq/releases/download/jq-${JQ_VER}/${JQ_BIN}"
chmod 0755 /usr/local/bin/jq
jq --version

YQ_VER=4.54.3
case "$TARGETARCH" in
  amd64) YQ_BIN=yq_linux_amd64 ;;
  arm64) YQ_BIN=yq_linux_arm64 ;;
  *)     echo "unsupported TARGETARCH: $TARGETARCH"; exit 1 ;;
esac
curl -fsSL -o /usr/local/bin/yq \
  "https://github.com/mikefarah/yq/releases/download/v${YQ_VER}/${YQ_BIN}"
chmod 0755 /usr/local/bin/yq
yq --version
