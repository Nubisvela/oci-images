FROM golang:1.27-alpine3.24

RUN go install github.com/golangci/golangci-lint/v2/cmd/golangci-lint@v2.15.0 &&\
    go install golang.org/x/vuln/cmd/govulncheck@latest && \
    go clean -cache && \
    go clean -modcache && \
    apk update && \
    apk add --no-cache bash git git-lfs ca-certificates jq curl zstd && \
    update-ca-certificates

WORKDIR /workspace
