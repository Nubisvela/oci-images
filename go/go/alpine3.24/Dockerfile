FROM golang:1.27-alpine3.24

RUN apk update && \
    apk add --no-cache ca-certificates curl && \
    update-ca-certificates

WORKDIR /workspace
