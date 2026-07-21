# Github/Gitea Runner 基础镜像

本目录下的是用于运行 Github/Gitea 工作流任务最小依赖镜像。

镜像列表：

- `nubisvela/cicd-runner:alpine`
- `nubisvela/cicd-runner:alpine-cn`
- `nubisvela/cicd-runner:slim`
- `nubisvela/cicd-runner:slim-cn`

镜像构建命令：

- `alpine.dockerfile`

```shell
docker build -t nubisvela/cicd-runner:alpine -f alpine.dockerfile .
```

- `alpine-cn.dockerfile`

```shell
docker build -t nubisvela/cicd-runner:alpine-cn -f alpine-cn.dockerfile .
```

- `slim.dockerfile`

```shell
docker build -t nubisvela/cicd-runner:slim -f slim.dockerfile .
```

- `slim-cn.dockerfile`

```shell
docker build -t nubisvela/cicd-runner:slim-cn -f slim-cn.dockerfile .
```
