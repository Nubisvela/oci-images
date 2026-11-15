# OCI Containers

## 简介

镜像仓库有两个：
- 海外的 Docker Hub（需稳定的外网网络）
- 国内的华为云 SWR（针对国内网络环境优化）

华为云的地域为**华南-广州1**。

进入到**镜像目录**下，执行以下命令构建和推送镜像：

- Docker Hub
```shell
just publish
```

- 华为云 SWR
```shell
just publish-cn
```

也可以在**本项目根目录**批量发布所有 CI/CD worker 镜像：

- Docker Hub
```shell
just publish-all-cicd-workers
```

- 华为云 SWR
```shell
just publish-cn-all-cicd-workers
```

## 镜像列表

- [CI/CD worker](./cicd-worker)
- [.NET CI/CD worker](./dotnet/cicd-worker)
- [Go CI/CD worker](./go/cicd-worker)
- [Go + govips builder/runtime](./go/govips)
- [Node.js CI/CD worker](./node/cicd-worker)
- [Node.js + pnpm CI/CD worker](./node/pnpm-cicd-worker)
- [Node.js + Astro CI/CD worker](./node/astro-cicd-worker)
