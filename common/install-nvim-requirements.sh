#!/usr/bin/env bash
set -eo pipefail

# Ubuntu 的 Python provider、LuaRocks 和 Telescope 依赖。
sudo apt install python3-pynvim luarocks ripgrep fd-find
if ! command -v npm >/dev/null; then
    export NVM_DIR="${NVM_DIR:-$HOME/.nvm}"
    if [[ ! -s "$NVM_DIR/nvm.sh" ]]; then
        PROFILE=/dev/null bash "$(dirname "${BASH_SOURCE[0]}")/install-nvm.sh"
    fi
    source "$NVM_DIR/nvm.sh"
    nvm install --lts
fi
if ! npm list -g neovim >/dev/null 2>&1; then
    npm install -g neovim
fi

if ! command -v tree-sitter >/dev/null; then
    mkdir -p "$HOME/.local/bin"
    bin_file=$(mktemp "$HOME/.local/bin/.tree-sitter.XXXXXXXX")
    trap 'rm -f -- "$bin_file"' EXIT
    curl -fsSL https://github.com/tree-sitter/tree-sitter/releases/download/v0.23.0/tree-sitter-linux-x64.gz | gzip -dc > "$bin_file"
    chmod 755 "$bin_file"
    mv "$bin_file" "$HOME/.local/bin/tree-sitter"
fi
