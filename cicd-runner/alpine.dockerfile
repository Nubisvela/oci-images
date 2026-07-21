FROM node:24-alpine

RUN apk add --no-cache git ca-certificates && \
    update-ca-certificates

WORKDIR /workspace
