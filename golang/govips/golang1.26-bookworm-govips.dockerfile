# syntax=docker/dockerfile:1

FROM golang:1.26-bookworm

LABEL org.opencontainers.image.authors="Nubisvela"
LABEL version="govips 2.18.0"
LABEL description="Golang 1.26 bookworm image with github.com/davidbyttow/govips dependencies"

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
