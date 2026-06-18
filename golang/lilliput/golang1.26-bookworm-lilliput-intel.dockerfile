# syntax=docker/dockerfile:1

FROM golang:1.26-bookworm

LABEL org.opencontainers.image.authors="Nubisvela"
LABEL version="lilliput 1.5.0"
LABEL description="Build image with github.com/discord/lilliput dependencies for modern Intel CPU."

COPY --chmod=0755 ./build-deps-linux.sh .

RUN apt-get update && apt-get install -y --no-install-recommends \
    git \
    ca-certificates \
    tzdata \
    cmake \
    build-essential \
    autoconf \
    automake \
    libtool \
    nasm \
    binutils \
    pkg-config \
    meson \
    ninja-build \
    python3-setuptools \
    zlib1g-dev \
    libwebp-dev \
    libgif-dev \
    liblcms2-dev \
    libdav1d-dev \
    && update-ca-certificates \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/* \
    && ./build-deps-linux.sh --arch=amd64
