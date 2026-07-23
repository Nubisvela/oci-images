FROM node:24-alpine

RUN apk add --no-cache bash git ca-certificates && \
    update-ca-certificates && \
    sed -i 's/dl-cdn.alpinelinux.org/mirrors.aliyun.com/g' /etc/apk/repositories && \
    npm config set registry https://registry.npmmirror.com

WORKDIR /workspace
