#!/usr/bin/env bash
set -e

# 保留原入口的 Zsh 安装和默认 Shell 设置。
sudo apt install zsh -y
"$(dirname "$(realpath "${BASH_SOURCE[0]}")")/../common/install-oh-my-zsh.sh"
chsh -s /bin/zsh
