FROM golang:1.27-alpine

LABEL org.opencontainers.image.authors="Nubisvela"
LABEL version="govips 2.20.0"
LABEL description="Golang 1.27 Alpine 3.24 image with github.com/davidbyttow/govips runtime dependencies"

# Install runtime dependencies.
# Note: `libavif` and `libheif` are required for AVIF format support.
RUN apk update && \
    apk add --no-cache \
    ca-certificates \
    tzdata \
    vips \
    libavif \
    libheif \
    curl \
    && update-ca-certificates
