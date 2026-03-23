#!/usr/bin/env bash
set -Eeuo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SCRIPTS_DIR="$ROOT_DIR/scripts"

if [[ ! -d "$SCRIPTS_DIR" ]]; then
  echo "❌ scripts 目录不存在: $SCRIPTS_DIR"
  exit 1
fi

source "$SCRIPTS_DIR/common.sh"

log_info "开始执行企业级安装流程..."

run_step "系统检查" bash "$SCRIPTS_DIR/check_system.sh"
run_step "安装 Homebrew" bash "$SCRIPTS_DIR/install_brew.sh"
run_step "安装基础工具" bash "$SCRIPTS_DIR/install_base_tools.sh"
run_step "配置 Python 环境" bash "$SCRIPTS_DIR/setup_python.sh"
run_step "配置 Node 环境" bash "$SCRIPTS_DIR/setup_node.sh"
run_step "安装 OpenClaw" bash "$SCRIPTS_DIR/install_openclaw.sh"
run_step "安装项目依赖" bash "$SCRIPTS_DIR/install_project_deps.sh"
run_step "环境校验" bash "$SCRIPTS_DIR/verify_env.sh"
run_step "启动服务" bash "$SCRIPTS_DIR/start_service.sh"

log_success "全部完成。"