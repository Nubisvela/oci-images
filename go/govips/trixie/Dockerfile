FROM golang:1.27-trixie

LABEL org.opencontainers.image.authors="Nubisvela"
LABEL version="govips 2.20.0"
LABEL description="Golang 1.27 Debian Trixie image with github.com/davidbyttow/govips runtime dependencies"

# Install runtime dependencies.
# Note: `libavif16` and `libheif1` are required for AVIF format support.
RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates \
    tzdata \
    libvips42 \
    libheif1 \
    libavif16 \
    curl \
    && update-ca-certificates \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*
