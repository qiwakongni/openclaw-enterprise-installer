#!/usr/bin/env bash
set -Eeuo pipefail
source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/common.sh"

if command_exists brew; then
  log_success "Homebrew 已安装: $(brew --version | head -n 1)"
  exit 0
fi

log_warn "未检测到 Homebrew，开始安装..."
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

BREW_BIN="$(detect_brew_bin)"
if [[ -z "$BREW_BIN" ]]; then
  log_error "Homebrew 安装后仍未找到 brew 命令"
  exit 1
fi

if [[ "$(uname -m)" == "arm64" ]]; then
  append_shell_profile_once 'eval "$(/opt/homebrew/bin/brew shellenv)"' "$HOME/.zprofile"
  append_shell_profile_once 'eval "$(/opt/homebrew/bin/brew shellenv)"' "$HOME/.zshrc"
else
  append_shell_profile_once 'eval "$(/usr/local/bin/brew shellenv)"' "$HOME/.zprofile"
  append_shell_profile_once 'eval "$(/usr/local/bin/brew shellenv)"' "$HOME/.zshrc"
fi

ensure_brew_env

if ! command_exists brew; then
  log_error "brew 环境注入失败"
  exit 1
fi

log_success "Homebrew 安装成功"
