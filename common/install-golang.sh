#!/usr/bin/env bash
set -euo pipefail

# 默认沿用系统级安装，可用 --user 安装到个人目录。
prefix=/usr/local
version=1.21.1
if [[ ${1:-} == --user ]]; then
    prefix="$HOME/.local"
    version=1.25.5
    shift
fi
version=${1:-$version}
if [[ $# -gt 1 || ! $version =~ ^[0-9]+\.[0-9]+(\.[0-9]+)?((rc|beta)[0-9]+)?$ ]]; then
    echo "用法：$0 [--user] [Go 版本号]" >&2
    exit 2
fi

mkdir -p "$prefix"
work_dir=$(mktemp -d "$prefix/.go-install.XXXXXXXX")
trap 'rm -rf -- "$work_dir"' EXIT
curl -fL --retry 3 -o "$work_dir/go.tar.gz" "https://go.dev/dl/go${version}.linux-amd64.tar.gz"
tar -xzf "$work_dir/go.tar.gz" -C "$work_dir"
"$work_dir/go/bin/go" version
if [[ -e "$prefix/go" ]]; then
    backup=$(mktemp -d "$prefix/go.bak.XXXXXXXX")
    mv "$prefix/go" "$backup/go"
    echo "上一版 Go 已备份到 $backup/go"
fi
mv "$work_dir/go" "$prefix/go"

if [[ $prefix == /usr/local ]]; then
    echo 'export PATH=$PATH:/usr/local/go/bin' > /etc/profile.d/go.sh
else
    mkdir -p "$prefix/bin"
    ln -sfn "$prefix/go/bin/go" "$prefix/bin/go"
    ln -sfn "$prefix/go/bin/gofmt" "$prefix/bin/gofmt"
    "$prefix/go/bin/go" env -w GOPROXY=https://goproxy.cn,direct
fi
