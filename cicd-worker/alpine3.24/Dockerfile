FROM alpine:3.24

RUN apk update && \
    apk add --no-cache bash git ca-certificates && \
    update-ca-certificates

WORKDIR /workspace
