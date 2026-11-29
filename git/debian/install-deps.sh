#!/bin/sh
set -euo pipefail

apt-get update
apt-get install -y --no-install-recommends ca-certificates curl tzdata \
    libcurl4 libssl3 libexpat1 zlib1g pcre2-utils
apt-get clean
rm -rf /var/lib/apt/lists/*

update-ca-certificates

case "$TARGETARCH" in
  amd64)
      TARBALL="git-lfs-linux-amd64-v${GIT_LFS_VERSION}.tar.gz"
      ;;
  arm64)
      TARBALL="git-lfs-linux-arm64-v${GIT_LFS_VERSION}.tar.gz"
      ;;
  *)  echo "unsupported TARGETARCH: $TARGETARCH"; exit 1 ;;
esac

mkdir -p /tmp/git-lfs
curl -fsSL -o /tmp/git-lfs.tar.gz \
  "https://github.com/git-lfs/git-lfs/releases/download/v${GIT_LFS_VERSION}/${TARBALL}"
tar -xzf /tmp/git-lfs.tar.gz -C /tmp/git-lfs --strip-components=1
mv /tmp/git-lfs/git-lfs /usr/local/bin
chmod 0755 /usr/local/bin/git-lfs
rm -rf /tmp/git-lfs /tmp/git-lfs.tar.gz
