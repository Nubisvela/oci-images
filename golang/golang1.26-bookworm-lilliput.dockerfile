# syntax=docker/dockerfile:1
# Build environment for github.com/discord/lilliput

FROM golang:1.26-bookworm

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
    libjpeg62-turbo-dev \
    zlib1g-dev \
    libpng-dev \
    libwebp-dev \
    libgif-dev \
    libopencv-dev \
    libbz2-dev \
    liblcms2-dev \
    libavcodec-dev \
    libavformat-dev \
    libavutil-dev \
    libswscale-dev \
    libavfilter-dev \
    libavdevice-dev \
    libaom-dev \
    libdav1d-dev \
    libavif-dev \
    && update-ca-certificates \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*
