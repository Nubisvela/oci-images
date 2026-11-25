FROM golang:1.27-alpine3.24

RUN apk update && \
    apk add --no-cache tini ca-certificates curl tzdata && \
    update-ca-certificates

WORKDIR /workspace
