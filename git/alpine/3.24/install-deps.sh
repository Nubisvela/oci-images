#!/bin/sh
set -euo pipefail

if [ ! -z "$USE_CN_MIRROR" ]; then
    npm config set registry https://registry.npmmirror.com
    sed -i "s/dl-cdn.alpinelinux.org/mirrors.aliyun.com/g" /etc/apk/repositories
fi

apk update
apk add --no-cache bash git-lfs ca-certificates curl perl

update-ca-certificates

apk add --no-cache --virtual .build-deps \
    build-base zlib-dev openssl-dev curl-dev expat-dev pcre2-dev
curl -fsSL -o /tmp/git.tar.gz \
    "https://www.kernel.org/pub/software/scm/git/git-${GIT_VER}.tar.gz"
mkdir -p /usr/src/git
tar -xzf /tmp/git.tar.gz -C /usr/src/git --strip-components=1
cd /usr/src/git
{ echo 'NO_GETTEXT=YesPlease';   echo 'NO_REGEX=YesPlease'
    echo 'NO_SYS_POLL_H=1';        echo 'ICONV_OMITS_BOM=Yes'
    echo 'INSTALL_SYMLINKS=1';     echo 'USE_LIBPCRE2=YesPlease'
    echo 'NO_RUST=YesPlease';      echo 'NO_TCLTK=YesPlease'
    echo 'NO_PYTHON=YesPlease'; } > config.mak
make -j"$(nproc)" prefix=/usr/local all
make prefix=/usr/local install
cd /; rm -rf /usr/src/git /tmp/git.tar.gz
apk add --no-cache libcurl libexpat pcre2 zlib
apk del .build-deps
rm -rf /var/cache/apk/*
git --version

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
