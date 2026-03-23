#!/usr/bin/env bash
set -Eeuo pipefail
source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/common.sh"

ensure_brew_env

VENV_DIR="$PROJECT_ROOT/.venv"
if [[ ! -d "$VENV_DIR" ]]; then
  log_error ".venv 不存在，请先执行 setup_python.sh"
  exit 1
fi

source "$VENV_DIR/bin/activate"

cd "$PROJECT_ROOT"

if [[ -f "requirements.txt" ]]; then
  log_info "安装 Python 依赖..."
  pip install -r requirements.txt
else
  log_warn "未找到 requirements.txt，跳过 Python 依赖安装"
fi

if [[ -f "package.json" ]]; then
  log_info "安装 Node 依赖..."
  npm install
else
  log_warn "未找到 package.json，跳过 Node 依赖安装"
fi

if [[ -f ".env.example" && ! -f ".env" ]]; then
  log_info "检测到 .env.example，自动复制为 .env"
  cp .env.example .env
  log_warn "请检查并补充 .env 配置"
fi

log_success "项目依赖安装完成"
