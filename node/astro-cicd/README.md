# Astro CI/CD 镜像

## 简介

本目录下的镜像用于运行依赖 Node.js + pnpm 环境的工作流任务，适用于 Github/Gitea/Forgejo。

基线为 Node.js LTS + pnpm 12 + Astro 7 版本。

- 添加 Cloudflare CLI：`cf`
- 添加搜索工具：`fd`
- 添加压缩工具：`zstd`、`brotli`、`gzip`

## 镜像列表

### Alpine 3.24

- `nubisvela/astro:5-cicd-alpine`
- `nubisvela/astro:latest-cicd-alpine`
- `nubisvela/astro:cicd-alpine`

### Debian trixie slim

- `nubisvela/astro:5-cicd`
- `nubisvela/astro:latest-cicd`
- `nubisvela/astro:cicd`
