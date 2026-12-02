#!/usr/bin/env bash
set -e

# Shell 配置由 dotfiles 管理，这里只获取框架和插件。
zsh_dir="${ZSH:-$HOME/.oh-my-zsh}"
plugin_dir="${ZSH_CUSTOM:-$zsh_dir/custom}/plugins"

clone_if_missing() {
    local url=$1 target=$2
    if [[ ! -d "$target" ]]; then
        git clone "$url" "$target"
    fi
}

clone_if_missing "${OHMYZSH_HOME:-https://github.com/ohmyzsh/ohmyzsh.git}" "$zsh_dir"
mkdir -p "$plugin_dir"
clone_if_missing "${ZSH_AUTOSUGGESTIONS_HOME:-https://github.com/zsh-users/zsh-autosuggestions.git}" "$plugin_dir/zsh-autosuggestions"
clone_if_missing "${ZSH_SYNTAX_HIGHLIGHTING_HOME:-https://github.com/zsh-users/zsh-syntax-highlighting.git}" "$plugin_dir/zsh-syntax-highlighting"
clone_if_missing https://github.com/wting/autojump.git "$plugin_dir/autojump"
