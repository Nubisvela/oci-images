# .NET SDK CI/CD 镜像

本目录下的镜像用于运行依赖 .NET SDK 的工作流任务，适用于 Github/Gitea/Forgejo。

基线包括 .NET STS (Standard Term Support, formerly 'current') 和 LTS (Long Term Support) 版本。

镜像列表：

### Alpine 3.24

- `nubisvela/dotnet:11.0-cicd-alpine`
- `nubisvela/dotnet:sts-cicd-alpine`
- `nubisvela/dotnet:cicd-alpine`
- `nubisvela/dotnet:10.0-cicd-alpine`
- `nubisvela/dotnet:lts-cicd-alpine`

### Debian trixie

- `nubisvela/dotnet:11.0-cicd`
- `nubisvela/dotnet:sts-cicd`
- `nubisvela/dotnet:cicd`
- `nubisvela/dotnet:10.0-cicd`
- `nubisvela/dotnet:lts-cicd`
