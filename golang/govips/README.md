# govips golang 构建镜像

本目录下的镜像用于编译 Go 应用程序，针对 github.com/davidbyttow/govips 预安装/构建了 C 依赖库。

镜像列表：

- `nubisvela/golang:1.26-bookworm-govips`
- `nubisvela/golang:1.26-alpine-govips`

镜像构建命令：

- `golang1.26-bookworm-govips.dockerfile`

```shell
docker build -t nubisvela/golang:1.26-bookworm-govips -f golang1.26-bookworm-govips.dockerfile .
```

- `golang1.26-alpine3.24-govips.dockerfile`

```shell
docker build -t nubisvela/golang:1.26-alpine3.24-govips -f golang1.26-alpine3.24-govips.dockerfile .
```
