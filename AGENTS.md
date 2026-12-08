# AGENTS.md — dotfiles

个人 macOS 开发环境配置（**公开仓库**），通过 `make` 以软链接方式安装到 `$HOME`。

## 结构

| 目录 | 内容 | 安装目标 |
|---|---|---|
| `nvim/` | Neovim `init.lua` | `~/.config/nvim` |
| `zshrc/antigen` | zsh 配置（antigen、代理探测、autosuggestions） | `~/.zshrc` |
| `git/` | `gitconfig`、全局 `gitignore` | `~/.gitconfig`、`~/.gitignore` |
| `kitty/` | kitty 终端配置与主题 | `~/.config/kitty` |
| `iterm2/` | iTerm2 动态 Profile + `install_profile.py` | iTerm2 DynamicProfiles |
| `ssh/` | `config`、`allowed_signers` | `~/.ssh/` |
| `agents/` | Claude Code 状态栏脚本 | `~/.claude/statusline-command.sh` |
| `rime/` | 鼠须管（雾凇小鹤双拼 + 万象语法模型 + 外观） | `~/Library/Rime/*.custom.yaml` |
| `zed/` | Zed 编辑器配置 | `~/.config/zed/settings.json` |
| `Brewfile` | Homebrew 软件包与桌面 App 清单 | `make brew` |

## 常用命令

```bash
make all
make zsh
make iterm2
```

## 约定

- 新增配置项同时更新 `Makefile` 目标，保持“软链接 + 幂等”的安装方式（`ln -sf` / `ln -sfn`）。
- 修改 zsh 启动逻辑要关注启动速度，网络探测类操作必须带超时（如代理探测 1s）。
- iTerm2 字体名必须是有效的 PostScript 名称。

## 安全（公开仓库红线）

- 绝不提交密码、Token、私钥、代理订阅链接、内网主机名/IP 明细。
- 私密内容放在不入库的本地文件：`~/.ssh/config.local`、`~/.gitconfig.local`，由入库配置 `Include` / `[include]` 引用。
- 提交前用 `git diff --cached` 确认没有私密信息。

## 提交规范

`<模块>: <说明>`，如 `zshrc: add 1s timeout to proxy probe`、`kitty: disable monitor sync`。
