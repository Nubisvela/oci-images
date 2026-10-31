FROM node:26-alpine3.24

RUN npm install -g npm@latest && \
    apk update && \
    apk add --no-cache bash git git-lfs ca-certificates && \
    update-ca-certificates

WORKDIR /workspace
