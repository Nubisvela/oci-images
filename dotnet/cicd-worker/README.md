# .NET SDK CI/CD Worker 镜像

本目录下的镜像用于运行依赖 .NET SDK 的工作流任务，适用于 Github/Gitea/Forgejo。

基线为 .NET 10 版本。

准备工作：

```shell
wget -q --show-progress https://dot.net/v1/dotnet-install.sh
```

镜像列表：

- `nubisvela/dotnet-sdk:10.0-alpine-cicd`
- `nubisvela/dotnet-sdk:10.0-slim-cicd`

镜像构建命令：

- `dotnet-sdk-10.0-alpine-cicd.dockerfile`

```shell
./dotnet-install.sh --channel "10.0" --install-dir ".tmp/10.0-linux-musl-x64" --architecture "x64" --os "linux-musl" --no-path

docker build \
  --build-arg DOTNET_VERSION=$(./dotnet-install.sh \
    --channel "10.0" \
    --install-dir ".tmp/10.0-linux-musl-x64" \
    --architecture "x64" \
    --os "linux-musl" \
    --no-path \
    --dry-run \
    | rg -o '[0-9]+\.[0-9]+\.[0-9]+' \
    | head -1) \
  -t nubisvela/dotnet-sdk:10.0-alpine-cicd \
  -f dotnet-sdk-10.0-alpine-cicd.dockerfile .
```

- `dotnet-sdk-10.0-slim-cicd.dockerfile`

```shell
./dotnet-install.sh --channel "10.0" --install-dir ".tmp/10.0-linux-x64" --architecture "x64" --os "linux" --no-path

docker build \
  --build-arg DOTNET_VERSION=$(./dotnet-install.sh \
    --channel "10.0" \
    --install-dir ".tmp/10.0-linux-musl-x64" \
    --architecture "x64" \
    --os "linux-musl" \
    --no-path \
    --dry-run \
    | rg -o '[0-9]+\.[0-9]+\.[0-9]+' \
    | head -1) \
  -t nubisvela/dotnet-sdk:10.0-slim-cicd \
  -f dotnet-sdk-10.0-slim-cicd.dockerfile .
```
