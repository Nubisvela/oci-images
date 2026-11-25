#!/bin/sh
set -euo pipefail

if [ ! -z "$USE_CN_MIRROR" ]; then
    npm config set registry https://registry.npmmirror.com
    sed -i "s/dl-cdn.alpinelinux.org/mirrors.aliyun.com/g" /etc/apk/repositories
fi

apt-get update
apt-get install -y --no-install-recommends git-lfs ca-certificates curl xz-utils

update-ca-certificates

apt-get install -y --no-install-recommends \
    build-essential zlib1g-dev libpcre2-dev \
    libssl-dev libcurl4-openssl-dev libexpat1-dev gettext perl
curl -fsSL -o /tmp/git.tar.xz \
    "https://www.kernel.org/pub/software/scm/git/git-${GIT_VER}.tar.xz"
tar -xJf /tmp/git.tar.xz -C /tmp
cd "/tmp/git-${GIT_VER}"
make -j"$(nproc)" prefix=/usr/local NO_TCLTK=YesPlease USE_LIBPCRE2=YesPlease all
make prefix=/usr/local NO_TCLTK=YesPlease install
cd /; rm -rf "/tmp/git-${GIT_VER}" /tmp/git.tar.xz /var/lib/apt/lists/*
git --version

apt-get purge -y build-essential libssl-dev libcurl4-openssl-dev \
    libexpat1-dev libpcre2-dev zlib1g-dev gettext
apt-get clean
rm -rf /var/lib/apt/lists/*

case "$TARGETARCH" in
  amd64) JQ_BIN=jq-linux-amd64 ;;
  arm64) JQ_BIN=jq-linux-arm64 ;;
  *)     echo "unsupported TARGETARCH: $TARGETARCH"; exit 1 ;;
esac
curl -fsSL -o /usr/local/bin/jq \
  "https://github.com/jqlang/jq/releases/download/jq-${JQ_VER}/${JQ_BIN}"
chmod 0755 /usr/local/bin/jq
jq --version

case "$TARGETARCH" in
  amd64) YQ_BIN=yq_linux_amd64 ;;
  arm64) YQ_BIN=yq_linux_arm64 ;;
  *)     echo "unsupported TARGETARCH: $TARGETARCH"; exit 1 ;;
esac
curl -fsSL -o /usr/local/bin/yq \
  "https://github.com/mikefarah/yq/releases/download/v${YQ_VER}/${YQ_BIN}"
chmod 0755 /usr/local/bin/yq
yq --version
