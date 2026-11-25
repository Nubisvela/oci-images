FROM golang:1.27-trixie

RUN apt-get update && \
    apt-get install -y --no-install-recommends tini ca-certificates curl tzdata && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/* && \
    update-ca-certificates

WORKDIR /workspace
