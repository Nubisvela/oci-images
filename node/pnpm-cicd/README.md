# pnpm CI/CD 镜像

## 简介

本目录下的镜像用于运行依赖 Node.js + pnpm 环境的工作流任务，适用于 Github/Gitea/Forgejo。

基线为 Node.js LTS + pnpm 12 版本。

## 镜像列表

### Alpine 3.24

- `nubisvela/pnpm:12-cicd-alpine`
- `nubisvela/pnpm:latest-cicd-alpine`
- `nubisvela/pnpm:cicd-alpine`

### Debian trixie slim

- `nubisvela/pnpm:12-cicd`
- `nubisvela/pnpm:latest-cicd`
- `nubisvela/pnpm:cicd`
