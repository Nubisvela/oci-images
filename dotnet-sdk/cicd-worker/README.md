# .NET SDK CI/CD Worker 镜像

本目录下的镜像用于运行依赖 .NET SDK 的工作流任务，适用于 Github/Gitea/Forgejo。

基线为 .NET 10/11 版本。

准备工作：

```shell
wget -q --show-progress https://dot.net/v1/dotnet-install.sh
```

镜像列表：

- `nubisvela/dotnet-sdk:10.0-alpine-cicd`
- `nubisvela/dotnet-sdk:10.0-slim-cicd`
- `nubisvela/dotnet-sdk:11.0-alpine-cicd`
- `nubisvela/dotnet-sdk:11.0-slim-cicd`

