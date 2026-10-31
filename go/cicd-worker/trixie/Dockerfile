FROM golang:1.27-trixie

RUN go install github.com/golangci/golangci-lint/v2/cmd/golangci-lint@v2.15.0 &&\
    go install golang.org/x/vuln/cmd/govulncheck@latest && \
    go clean -cache && \
    go clean -modcache && \
    apt-get update && \
    apt-get install -y --no-install-recommends git git-lfs ca-certificates jq curl zstd && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/* && \
    update-ca-certificates

WORKDIR /workspace
