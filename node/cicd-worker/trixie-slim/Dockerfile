FROM node:26-trixie-slim

RUN npm install -g npm@latest && \
    apt-get update && \
    apt-get install -y --no-install-recommends git git-lfs ca-certificates curl && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/* && \
    update-ca-certificates

WORKDIR /workspace
