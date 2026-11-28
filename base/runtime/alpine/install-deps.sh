#!/bin/sh
set -euo pipefail

apk update
apk add --no-cache tini ca-certificates tzdata curl bash
rm -rf /var/cache/apk/*

update-ca-certificates

ln -s /sbin/tini /usr/bin/tini
