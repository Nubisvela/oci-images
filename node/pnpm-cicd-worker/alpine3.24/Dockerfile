FROM nubisvela/node:alpine-cicd

ENV PATH="/root/.local/share/pnpm/bin:${PATH}"

RUN wget -qO- https://get.pnpm.io | env ENV="/etc/profile" SHELL="$(which sh)" sh - && \
    . /etc/profile && \
    pnpm --version

WORKDIR /workspace
