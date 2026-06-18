# lilliput golang 构建镜像

本目录下的镜像用于编译 Go 应用程序，针对 github.com/discord/lilliput 预安装/构建了 C 依赖库。

镜像列表：

- `nubisvela/golang:1.26-bookworm-lilliput`，适用于目标机器为现代通用 CPU 的镜像，兼容 Intel 和 AMD。
- `nubisvela/golang:1.26-bookworm-lilliput-intel`，适用于目标机器为现代 Intel CPU 的镜像。
- `nubisvela/golang:1.26-bookworm-lilliput-ivybridge`，适用于目标机器为 Intel Ivy Bridge CPU 的镜像。

对于 Intel Ivy Bridge CPU，通过官方提供的 [build-deps-linux.sh](https://github.com/discord/lilliput/blob/v1.5.0/deps/build-deps-linux.sh) 脚本编译依赖库，
修改脚本中的环境变量为：

```shell
# Optimize for modern x86-64 while maintaining compatibility
ARCH_CFLAGS="-fPIC -O3 -march=x86-64-v2 -mtune=ivybridge"
ARCH_CXXFLAGS="-fPIC -O3 -march=x86-64-v2 -mtune=ivybridge"

# Base instruction sets that will always be used
CPU_BASELINE="SSE4_2,AVX"
```

这里做了三个关键调整：

1. `-march=x86-64-v2`：将指令集要求降低到 `x86-64-v2` 级别。这个级别兼容你CPU支持的 `SSE4.2`、`POPCNT`、`AES` 等指令，但不包含 `AVX2`，从而保证兼容性。
2. `-mtune=ivybridge`：告诉编译器在生成代码时，针对 Intel Ivy Bridge 微架构进行性能调优，在保证兼容的同时尽量提升运行效率。
3. `-DCPU_BASELINE=SSE4_2,AVX`：移除 `AVX2,FMA3`，以避免 OpenCV 在编译时启用这些不兼容的优化。

CPU 指令集兼容性说明：lilliput 依赖的 C 库（如 libjpeg-turbo、opencv 等）利用现代 CPU 的指令进行硬件加速，在老旧 CPU 上会直接崩溃无法运行，表现为执行二进制文件报错 `Illegal instruction`，通过 `podman inspect <ID> --format='{{.State.ExitCode}} {{.State.Error}}'` 检查容器退出码（Exit Code）为 132。

`build-deps-linux.sh` 脚本只保留构建需要特定指令集优化的依赖（即上述的 `ARCH_CFLAGS`、`ARCH_CXXFLAGS` 和 `CPU_BASELINE`），其余依赖通过 APT 安装，包括：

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

- `golang1.26-bookworm-lilliput-ivybridge.dockerfile`

```shell
docker build -t nubisvela/golang:1.26-bookworm-lilliput-ivybridge -f golang1.26-bookworm-lilliput-ivybridge.dockerfile .
```

目前镜像仅支持 `x86_64/amd64` 架构，对应 lilliput 版本 v1.5.0。
