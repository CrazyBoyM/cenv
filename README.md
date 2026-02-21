# cenv

一个用于快速切换 Claude CLI 账号订阅与模型 Provider 环境变量的 Bash 工具。

## 特性

- 单次编号切换：`cenv` 直接展示可用目标，输入一次编号即切换
- `0` 进入管理菜单：从快速切换页面直接进入完整管理
- 账号管理：添加/更新/删除 Claude 账号（`ANTHROPIC_AUTH_TOKEN`、`ANTHROPIC_BASE_URL`）
- Provider 管理：添加/更新/删除 Model Provider（支持自定义任意 `KEY=VALUE`）
- 安全展示：`current` 会对敏感字段打码显示
- 兼容命令：安装后 `claude-env` 作为别名可用

## 文件说明

- `bin/cenv`：主脚本
- `bin/claude-env`：兼容入口（调用 `cenv`）
- `install.sh`：安装到 `~/.local/bin`
- `uninstall.sh`：卸载脚本

## 安装

```bash
git clone https://github.com/CrazyBoyM/cenv.git
cd cenv
./install.sh
```

如果 `~/.local/bin` 不在 `PATH`，可执行：

```bash
echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.zshrc
source ~/.zshrc
```

## 使用

```bash
cenv
```

快速切换页中：

- 输入 `1..N`：切换到对应 `账号 | provider`
- 输入 `0`：进入管理菜单

常用子命令：

```bash
cenv switch
cenv menu
cenv add-account
cenv add-provider
cenv delete-account
cenv delete-provider
cenv current
```

## 配置文件

默认目录：`~/.claude`

- `profiles.json`：账号/provider 清单与当前激活项
- `settings.json`：实际生效的环境变量（切换时写入）
- `settings.json.bak`：切换前自动备份

可通过环境变量覆盖目录：

```bash
CLAUDE_DIR=/path/to/dir cenv
```

## License

[MIT](./LICENSE)
