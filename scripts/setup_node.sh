#!/usr/bin/env bash
set -Eeuo pipefail
source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/common.sh"

ensure_brew_env

if ! command_exists node; then
  log_error "node 不存在"
  exit 1
fi

if ! command_exists npm; then
  log_error "npm 不存在"
  exit 1
fi

NODE_VERSION="$(node -v)"
NPM_VERSION="$(npm -v)"

log_info "Node: $NODE_VERSION"
log_info "npm: $NPM_VERSION"

NODE_MAJOR="${NODE_VERSION#v}"
NODE_MAJOR="${NODE_MAJOR%%.*}"

MIN_NODE_MAJOR=18
if [[ "$NODE_MAJOR" -lt "$MIN_NODE_MAJOR" ]]; then
  log_warn "Node 版本低于 $MIN_NODE_MAJOR，开始升级..."
  brew upgrade node
fi

log_success "Node 环境配置完成"
