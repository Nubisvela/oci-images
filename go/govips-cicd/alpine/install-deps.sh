#!/bin/sh
set -euo pipefail

apk update
apk add --no-cache vips-dev build-base pkgconfig

update-ca-certificates
