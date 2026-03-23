#!/usr/bin/env bash
set -Eeuo pipefail
source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/common.sh"

ensure_brew_env
cd "$PROJECT_ROOT"

if [[ -d ".venv" ]]; then
  source ".venv/bin/activate"
fi

if [[ -f "main.py" ]]; then
  log_info "检测到 main.py，启动 Python 服务..."
  python main.py
  exit 0
fi

if [[ -f "package.json" ]]; then
  if grep -q '"start"' package.json; then
    log_info "检测到 package.json start 脚本，启动 Node 服务..."
    npm run start
    exit 0
  fi
fi

log_warn "未检测到可启动入口，跳过启动步骤"
