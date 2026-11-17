# OCI Containers

## 简介

镜像仓库有两个：
- **Docker Hub**：镜像命名空间为 `nubisvela`
- **华为云 SWR**：镜像命名空间为 `swr.cn-south-1.myhuaweicloud.com/nubisvela` （中国-华南-广州1）

基础镜像约定：
- Alpine 统一使用 3.24
- Debian 统一使用 13 "trixie"，如有则优先使用 slim 版
- 当不指定系统类型时，默认为 Debian

## 构建与推送

进入到**镜像目录**下，执行以下命令构建和推送镜像：

- Docker Hub
```shell
just publish
```

- 华为云 SWR
```shell
just publish-cn
```

也可以在**本项目根目录**批量发布所有镜像：

- Docker Hub
```shell
just publish-all
```

- 华为云 SWR
```shell
just publish-all-cn
```

## 镜像列表

- [CI/CD worker](./cicd-worker)
- [.NET CI/CD worker](./dotnet/cicd-worker)
- [Go CI/CD worker](./go/cicd-worker)
- [Go + govips builder/runtime](./go/govips)
- [Node.js CI/CD worker](./node/cicd-worker)
- [Node.js + pnpm CI/CD worker](./node/pnpm-cicd-worker)
- [Node.js + Astro CI/CD worker](./node/astro-cicd-worker)
