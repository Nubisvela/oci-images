#!/bin/sh
set -euo pipefail

curl -fsSL https://dl.dagger.io/dagger/install.sh | DAGGER_VERSION=$DAGGER_VERSION BIN_DIR=/usr/local/bin sh
