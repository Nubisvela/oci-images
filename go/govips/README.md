# Go + govips 构建镜像

## 简介

本目录下的镜像用于编译 Go 应用程序，针对 [govips](https://github.com/davidbyttow/govips) 预安装/构建了 C 依赖库。

## 镜像列表

### Alpine 3.24

**用于运行时**
- `nubisvela/go:alpine-govips`
- `nubisvela/go:alpine3.24-govips`
- `nubisvela/go:1.27-alpine-govips`
- `nubisvela/go:1.27-alpine3.24-govips`

**用于编译**
- `nubisvela/go:alpine-govips-cicd`
- `nubisvela/go:alpine3.24-govips-cicd`
- `nubisvela/go:1.27-alpine-govips-cicd`
- `nubisvela/go:1.27-alpine3.24-govips-cicd`

### Debian trixie

**用于运行时**
- `nubisvela/go:govips`
- `nubisvela/go:trixie-govips`
- `nubisvela/go:1.27-govips`
- `nubisvela/go:1.27-trixie-govips`

**用于编译**
- `nubisvela/go:govips-cicd`
- `nubisvela/go:trixie-govips-cicd`
- `nubisvela/go:1.27-govips-cicd`
- `nubisvela/go:1.27-trixie-govips-cicd`
