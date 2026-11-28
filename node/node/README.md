# Node.js 镜像

## 简介

基于 [nodejs/docker-node](https://github.com/nodejs/docker-node)。

注意：官方对 `arm64` + `musl` 架构（即 Alpine arm64）下的 Node.js 为“实验性支持（Experimental）”，官方不提供预编译的二进制版本，本镜像使用的是[非官方构建](https://unofficial-builds.nodejs.org/download/)的二进制版本，不建议用于生产环境。

## 镜像列表

### Alpine 3.24

- `nubisvela/node:26-alpine`
- `nubisvela/node:lts-alpine`

### Debian trixie slim

- `nubisvela/node:26`
- `nubisvela/node:lts`
