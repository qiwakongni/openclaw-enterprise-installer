#!/usr/bin/env bash
set -Eeuo pipefail
source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/common.sh"

ensure_brew_env

if ! command_exists python3; then
  log_error "python3 不存在"
  exit 1
fi

PYTHON_VERSION="$(python3 --version 2>&1)"
log_info "当前 Python: $PYTHON_VERSION"

VENV_DIR="$PROJECT_ROOT/.venv"

if [[ ! -d "$VENV_DIR" ]]; then
  log_info "创建虚拟环境: $VENV_DIR"
  python3 -m venv "$VENV_DIR"
else
  log_success "虚拟环境已存在: $VENV_DIR"
fi

source "$VENV_DIR/bin/activate"

python -m pip install --upgrade pip setuptools wheel

log_success "Python 环境配置完成"
