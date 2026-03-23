#!/usr/bin/env bash
set -Eeuo pipefail
source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/common.sh"

ensure_brew_env

VENV_DIR="$PROJECT_ROOT/.venv"
source "$VENV_DIR/bin/activate"

log_info "开始环境校验..."

command_exists brew || { log_error "brew 缺失"; exit 1; }
command_exists git || { log_error "git 缺失"; exit 1; }
command_exists python3 || { log_error "python3 缺失"; exit 1; }
command_exists pip3 || log_warn "pip3 不在 PATH，但虚拟环境内 pip 可用"
command_exists node || { log_error "node 缺失"; exit 1; }
command_exists npm || { log_error "npm 缺失"; exit 1; }

python --version
pip --version
node -v
npm -v
git --version

log_success "环境校验通过"
