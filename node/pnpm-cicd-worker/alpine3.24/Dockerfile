FROM nubisvela/node:alpine3.24-cicd

ENV PATH="/root/.local/share/pnpm/bin:${PATH}"

RUN wget -qO- https://get.pnpm.io | env ENV="/etc/profile" SHELL="$(which sh)" sh - && \
    . /etc/profile && \
    pnpm --version

WORKDIR /workspace
