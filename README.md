# openclaw Enterprise Installer (macOS)

适用于 macOS 的本地企业级一键安装工程。

## 功能

- 自动检测并安装 Homebrew
- 自动检测并安装 git / curl / wget / python / node
- 自动创建 `.venv`
- 自动安装 `requirements.txt` / `package.json` 依赖
- 自动复制 `.env.example` 到 `.env`
- 自动环境校验
- 自动尝试启动项目
- 全流程日志输出到 `logs/`

## 使用方法

安装教程

```bash
chmod +x install.sh scripts/*.sh
./install.sh

```

启动教程

```
// start server
openclaw gateway

// openWebUI
openclaw dashboard

```

## 目录说明

- `install.sh`: 主入口
- `scripts/common.sh`: 公共函数与日志封装
- `scripts/check_system.sh`: 系统与架构检查
- `scripts/install_brew.sh`: 安装 Homebrew
- `scripts/install_base_tools.sh`: 安装基础工具
- `scripts/setup_python.sh`: Python 虚拟环境
- `scripts/setup_node.sh`: Node/npm 版本检查
- `scripts/install_project_deps.sh`: 安装项目依赖
- `scripts/verify_env.sh`: 环境校验
- `scripts/start_service.sh`: 智能启动项目

## 适配范围

- macOS arm64 / x86_64
- 非 Docker
- 非 OpenClaw / CosyVoice 专项版本
