#!/bin/sh
set -euo pipefail

# see: https://learn.microsoft.com/en-us/dotnet/core/install/linux-alpine?tabs=dotnet10#dependencies
apk update
apk add --no-cache \
    ca-certificates \
    libgcc \
    libssl3 \
    libstdc++ \
    icu-libs icu-data-full \
    tzdata \
    krb5 \
    tini \
    bash \
    curl
rm -rf /var/cache/apk/*

update-ca-certificates
