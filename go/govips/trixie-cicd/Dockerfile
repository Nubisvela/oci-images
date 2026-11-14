FROM golang:1.27-trixie

LABEL org.opencontainers.image.authors="Nubisvela"
LABEL version="govips 2.20.0"
LABEL description="Golang 1.27 Debian Trixie image with github.com/davidbyttow/govips building dependencies"

RUN apt-get update && apt-get install -y --no-install-recommends \
    git \
    ca-certificates \
    tzdata \
    build-essential \
    libvips-dev \
    pkg-config \
    && update-ca-certificates \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*
