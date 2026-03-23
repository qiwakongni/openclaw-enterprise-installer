#!/usr/bin/env bash
set -Eeuo pipefail
source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/common.sh"

ensure_brew_env

log_info "更新 Homebrew..."
brew update

PACKAGES=(
  git
  wget
  curl
  python
  node
)

for pkg in "${PACKAGES[@]}"; do
  if brew list "$pkg" >/dev/null 2>&1; then
    log_success "$pkg 已安装"
  else
    log_warn "$pkg 未安装，开始安装..."
    brew install "$pkg"
  fi
done

log_success "基础工具安装完成"
