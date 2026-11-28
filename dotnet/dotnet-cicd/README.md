# .NET SDK CI/CD 镜像

本目录下的镜像用于运行依赖 .NET SDK 的工作流任务，适用于 Github/Gitea/Forgejo。

基线包括 .NET STS (Standard Term Support, formerly 'current') 和 LTS (Long Term Support) 版本。

镜像列表：

### Alpine 3.24

- `nubisvela/dotnet-cicd:11.0-alpine`
- `nubisvela/dotnet-cicd:sts-alpine`
- `nubisvela/dotnet-cicd:10.0-alpine`
- `nubisvela/dotnet-cicd:lts-alpine`

### Debian trixie slim

- `nubisvela/dotnet-cicd:11.0`
- `nubisvela/dotnet-cicd:sts`
- `nubisvela/dotnet-cicd:10.0`
- `nubisvela/dotnet-cicd:lts`
