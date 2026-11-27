#!/bin/sh
set -euo pipefail

if [ ! -z "$USE_CN_MIRROR" ]; then
    sed -i "s/dl-cdn.alpinelinux.org/mirrors.aliyun.com/g" /etc/apk/repositories
fi

apk update
apk add --no-cache bash ca-certificates curl

update-ca-certificates

apk add --no-cache --virtual .build-deps \
    linux-headers build-base musl-dev zlib-dev \
    openssl-dev curl-dev expat-dev pcre2-dev
curl -fsSL -o /tmp/git.tar.gz \
    "https://www.kernel.org/pub/software/scm/git/git-${GIT_VER}.tar.gz"
mkdir -p /usr/src/git
tar -xzf /tmp/git.tar.gz -C /usr/src/git --strip-components=1
cd /usr/src/git
{ echo 'NO_GETTEXT=YesPlease';   echo 'NO_REGEX=YesPlease'
    echo 'NO_SYS_POLL_H=1';        echo 'ICONV_OMITS_BOM=Yes'
    echo 'INSTALL_SYMLINKS=1';     echo 'USE_LIBPCRE2=YesPlease'
    echo 'NO_RUST=YesPlease';      echo 'NO_TCLTK=YesPlease'
    echo 'NO_PYTHON=YesPlease';    echo 'NO_PERL=YesPlease'; } > config.mak
make -j"$(nproc)" prefix=/usr/local all
make prefix=/usr/local install

cd /; rm -rf /usr/src/git /tmp/git.tar.gz

apk add --no-cache libcurl libexpat pcre2 zlib
apk del .build-deps
rm -rf /var/cache/apk/*

git --version

case "$TARGETARCH" in
  amd64)
      TARBALL="git-lfs-linux-amd64-v${GIT_LFS_VER}.tar.gz"
      ;;
  arm64)
      TARBALL="git-lfs-linux-arm64-v${GIT_LFS_VER}.tar.gz"
      ;;
  *)     echo "unsupported TARGETARCH: $TARGETARCH"; exit 1 ;;
esac

mkdir -p /usr/src/git-lfs
curl -fsSL -o /tmp/git-lfs.tar.gz \
  "https://github.com/git-lfs/git-lfs/releases/download/v${GIT_LFS_VER}/${TARBALL}"
tar -xzf /tmp/git-lfs.tar.gz -C /usr/src/git-lfs --strip-components=1
chmod +x /usr/src/git-lfs/install.sh
cd /usr/src/git-lfs/; ./install.sh
rm -rf /usr/src/git-lfs /tmp/git-lfs.tar.gz

git-lfs --version
