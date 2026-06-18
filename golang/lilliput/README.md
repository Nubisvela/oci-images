# lilliput golang 构建镜像

本目录下的镜像用于编译 Go 应用程序，针对 github.com/discord/lilliput 预安装/构建了 C 依赖库。

镜像列表：

- `nubisvela/golang:1.26-bookworm-lilliput`，适用于目标机器为现代通用 CPU 的镜像，兼容 Intel 和 AMD。
- `nubisvela/golang:1.26-bookworm-lilliput-intel`，适用于目标机器为现代 Intel CPU 的镜像。

对于 Intel Ivy Bridge CPU，通过官方提供的 [build-deps-linux.sh](https://github.com/discord/lilliput/blob/v1.5.0/deps/build-deps-linux.sh) 脚本编译依赖库，
脚本只保留构建需要特定指令集优化的依赖（即 `ARCH_CFLAGS`、`ARCH_CXXFLAGS` 和 `CPU_BASELINE`），其余依赖通过 APT 安装，包括：

- `zlib1g-dev`
- `libwebp-dev`
- `libgif-dev`
- `liblcms2-dev`
- `libdav1d-dev`

镜像构建命令：

- `golang1.26-bookworm-lilliputs.dockerfile`

```shell
docker build -t nubisvela/golang:1.26-bookworm-lilliput -f golang1.26-bookworm-lilliput.dockerfile .
```

- `golang1.26-bookworm-lilliputs-intel.dockerfile`

```shell
docker build -t nubisvela/golang:1.26-bookworm-lilliput-intel -f golang1.26-bookworm-lilliput-intel.dockerfile .
```

目前镜像仅支持 `x86_64/amd64` 架构，对应 lilliput 版本 v1.5.0。
