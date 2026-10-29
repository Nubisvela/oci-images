FROM nubisvela/pnpm:alpine3.24-cicd

ENV TELEMETRY_ENV_VAR=false

RUN pnpm install -g cf && \
    apk update && \
    apk add --no-cache fd zstd brotli gzip

WORKDIR /workspace
