# OCI Images

## Introduction

## Usage

镜像仓库有两个：
- **Docker Hub**：镜像命名空间为 `nubisvela`
- **华为云 SWR**：镜像命名空间为 `swr.ap-southeast-1.myhuaweicloud.com/nubisvela` （中国-香港）

## Image list

- [CI/CD worker](./cicd-worker)
- [.NET CI/CD worker](./dotnet/cicd-worker)
- [Go CI/CD worker](./go/cicd-worker)
- [Go + govips builder/runtime](./go/govips)
- [Node.js CI/CD worker](./node/cicd-worker)
- [Node.js + pnpm CI/CD worker](./node/pnpm-cicd-worker)
- [Node.js + Astro CI/CD worker](./node/astro-cicd-worker)

## Software versions

基础镜像约定：
- Alpine 统一使用 3.24
- Debian 统一使用 13 "trixie"，如有则优先使用 slim 版
- 当不指定系统类型时，默认为 Debian

所有镜像都安装的依赖：

| Program         | Alpine version | Debian version   |
| :-------------- | :------------- | :--------------- |
| bash            | 5.3.9          | 5.2.37           |
| curl            | 8.23.0         | 8.14.1           |
| ca-certificates | 20261020-r0    | 20250419+deb13u1 |
| tzdata          | 2026f-r0       | 2026f-0+deb13u1  |

CI/CD 镜像安装的依赖：

| Program                                       | Version |
| :-------------------------------------------- | :------ |
| [git](https://git.kernel.org/pub/scm/git/git) | 2.56.1  |
| [git-lfs](https://github.com/git-lfs/git-lfs) | 3.8.1   |
| [jq](https://github.com/jqlang/jq)            | 1.8.2   |
| [yq](https://github.com/mikefarah/yq)         | 4.54.3  |
| [rg](https://github.com/BurntSushi/ripgrep)   | 16.0.0  |
| [fd](https://github.com/sharkdp/fd)           | 10.5.2  |

构建时通过读取 `[deps.yaml](./deps.yaml)` 获取版本号。

## Build and push

To build and push images locally, you need to install just.

进入到**镜像目录**下，执行以下命令构建和推送镜像：

```shell
just publish
```

也可以在**本项目根目录**批量发布所有镜像：

```shell
just publish-matrix
```

## License

BSD-3-Clause
