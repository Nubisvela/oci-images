FROM nubisvela/node:trixie-slim-cicd

ENV PATH="/root/.local/share/pnpm/bin:${PATH}"

RUN curl -fsSL https://get.pnpm.io | env ENV="/etc/profile" SHELL="$(which sh)" sh - && \
    . /etc/profile && \
    pnpm --version

WORKDIR /workspace
