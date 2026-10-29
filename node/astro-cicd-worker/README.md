# Astro CI/CD Worker 镜像

## 简介

本目录下的镜像用于运行依赖 Node.js + pnpm 环境的工作流任务，适用于 Github/Gitea/Forgejo。

基线为 Node.js LTS + pnpm 12 版本。

- 添加 Cloudflare CLI：`cf`
- 添加搜索工具：`fd`
- 添加压缩工具：`zstd`、`brotli`、`gzip`

## 镜像列表

### Alpine 3.24

- `nubisvela/astro:alpine-cicd`
- `nubisvela/astro:alpine3.24-cicd`
- `nubisvela/astro:26-alpine-cicd`
- `nubisvela/astro:26-alpine3.24-cicd`

### Debian bookworm slim

- `nubisvela/astro:slim-cicd`
- `nubisvela/astro:bookworm-slim-cicd`
- `nubisvela/astro:26-slim-cicd`
- `nubisvela/astro:26-bookworm-slim-cicd`
