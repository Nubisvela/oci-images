# syntax=docker/dockerfile:1

FROM golang:1.26-alpine3.24

LABEL org.opencontainers.image.authors="Nubisvela"
LABEL version="govips 2.18.0"
LABEL description="Golang Alpine 3.24 image with github.com/davidbyttow/govips dependencies"

RUN apk add --no-cache \
    git \
    ca-certificates \
    tzdata \
    build-base \
    vips-dev \
    pkgconfig \
    && update-ca-certificates
