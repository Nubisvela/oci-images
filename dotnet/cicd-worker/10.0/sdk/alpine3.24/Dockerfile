FROM nubisvela/node:alpine3.24-cicd

ARG DOTNET_VERSION

ENV DOTNET_CLI_TELEMETRY_OPTOUT=1
ENV DOTNET_VERSION=${DOTNET_VERSION}
ENV PATH="$PATH:/root/.dotnet"

COPY --chmod=755 ./.tmp/10.0-linux-musl-x64/ /root/.dotnet/

RUN apk update && \
    apk add --no-cache icu-libs icu-dev icu-data-full

WORKDIR /workspace
