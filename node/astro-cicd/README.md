# Astro CI/CD 镜像

## 简介

本目录下的镜像用于运行依赖 Node.js + pnpm 环境的工作流任务，适用于 Github/Gitea/Forgejo。

基线为 Node.js LTS + pnpm 12 + Astro 7 版本。

- 添加 Cloudflare CLI：`cf`
- 添加搜索工具：`fd`
- 添加压缩工具：`zstd`、`brotli`、`gzip`

## 镜像列表

### Alpine 3.24

- `nubisvela/astro-cicd:5-alpine`
- `nubisvela/astro-cicd:latest-alpine`

### Debian trixie slim

- `nubisvela/astro-cicd:5`
- `nubisvela/astro-cicd:latest`
