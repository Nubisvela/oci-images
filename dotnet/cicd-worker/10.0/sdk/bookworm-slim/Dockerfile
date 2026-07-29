FROM nubisvela/cicd-worker:bookworm-slim

ARG DOTNET_VERSION

ENV DOTNET_CLI_TELEMETRY_OPTOUT=1
ENV DOTNET_VERSION=${DOTNET_VERSION}
ENV PATH="$PATH:/root/.dotnet"

COPY --chmod=755 ./.tmp/10.0-linux-x64/ /root/.dotnet/

RUN apt-get update && \
    apt-get install -y --no-install-recommends libicu-dev && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /workspace
