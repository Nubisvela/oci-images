FROM golang:1.27-alpine

LABEL org.opencontainers.image.authors="Nubisvela"
LABEL version="govips 2.20.0"
LABEL description="Golang 1.27 Alpine 3.24 image with github.com/davidbyttow/govips building dependencies"

RUN apk update && \
    apk add --no-cache \
    git \
    ca-certificates \
    tzdata \
    build-base \
    vips-dev \
    pkgconfig \
    && update-ca-certificates
