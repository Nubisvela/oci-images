# Node 镜像

官方 Dockerfile 源：

- [bookworm-slim](https://github.com/nodejs/docker-node/tree/main/24/bookworm-slim)
- [alpine](https://github.com/nodejs/docker-node/tree/main/24/alpine3.24)

对比官方做了如下修改：

- 仅保留 `x86_64` 和 `aarch64`，移除其他架构支持
- 移除 `Yarn`

镜像列表：

- `nubisvela/node:24-alpine`
- `nubisvela/node:24-slim`
