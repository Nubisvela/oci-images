FROM nubisvela/pnpm:trixie-slim-cicd

ENV TELEMETRY_ENV_VAR=false

RUN pnpm install -g cf && \
    apt-get update && \
    apt-get install -y --no-install-recommends fd-find zstd brotli gzip && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/* && \
    ln -s $(which fdfind) /usr/local/bin/fd

WORKDIR /workspace
