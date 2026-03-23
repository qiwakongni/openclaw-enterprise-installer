#!/usr/bin/env bash
set -Eeuo pipefail
source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/common.sh"

OS_NAME="$(uname -s)"
ARCH_NAME="$(uname -m)"

log_info "操作系统: $OS_NAME"
log_info "架构: $ARCH_NAME"

if [[ "$OS_NAME" != "Darwin" ]]; then
  log_error "当前脚本仅支持 macOS"
  exit 1
fi

if [[ "$ARCH_NAME" != "arm64" && "$ARCH_NAME" != "x86_64" ]]; then
  log_warn "未识别的 CPU 架构: $ARCH_NAME，继续执行，但可能需要手动调整"
fi

log_success "系统检查通过"
