# Linux
Linux Note

## 开发环境

- WSL 的挂载模板和应用步骤见 [WSL2](WSL2/README.md)。
- 在 Linux x86-64 上安装 Go，可执行 `bash common/install-golang.sh --user [版本号]` 将工具放入 `~/.local/bin`。系统级安装沿用 `sudo bash common/install-golang.sh [版本号]`。
- Oh My Zsh 和插件使用 `bash common/install-oh-my-zsh.sh`。NVM 使用 `PROFILE=/dev/null bash common/install-nvm.sh`，由个人配置负责加载 NVM。
- 编辑器工具按需安装。Go 语言工具使用 `bash common/install-go-editor-tools.sh`，Ubuntu x86-64 上的 Neovim 依赖使用 `bash common/install-nvim-requirements.sh`。
- 个人配置由 [dotfiles](https://github.com/pi12138/dotfiles) 管理。

## 编辑器容器

从 Linux 仓库根目录运行。Neovim Go 镜像使用旁边的 dotfiles 仓库作为配置来源，如果两个仓库的位置不同，请调整最后一个参数。

```sh
docker build -f containers/nvim-go/Dockerfile -t neovim-go:0.0.2 ../dotfiles/app/nvim/.config/nvim
docker compose -f containers/nvim-go/docker-compose.yml up -d
docker build -t nvchad -f containers/nvchad/Dockerfile containers/nvchad
```
