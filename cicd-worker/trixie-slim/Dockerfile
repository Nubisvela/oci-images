FROM debian:trixie-slim

RUN apt-get update && \
    apt-get install -y --no-install-recommends jq git git-lfs ca-certificates && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/* && \
    update-ca-certificates

WORKDIR /workspace
