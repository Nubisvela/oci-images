# Go CI/CD 镜像

## 简介

本目录下的镜像用于运行依赖 Go 环境的工作流任务，适用于 Github/Gitea/Forgejo。

基线为 Go 1.27 版本。

包含 `golangci-lint` 和 `govulncheck`。

## 镜像列表

### Alpine 3.24

- `nubisvela/go-cicd:1.27-alpine`
- `nubisvela/go-cicd:latest-alpine`

### Debian trixie slim

- `nubisvela/go-cicd:1.27`
- `nubisvela/go-cicd:latest`
