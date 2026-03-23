#!/usr/bin/env bash
set -Eeuo pipefail
source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/common.sh"

ensure_brew_env

log_info "开始检测 OpenClaw..."

if ! command_exists node; then
  log_error "Node 未安装，无法安装 OpenClaw"
  exit 1
fi

if ! command_exists npm; then
  log_error "npm 未安装，无法安装 OpenClaw"
  exit 1
fi

NPM_PREFIX="$(npm config get prefix)"
NPM_GLOBAL_BIN="$NPM_PREFIX/bin"
OPENCLAW_BIN="$NPM_GLOBAL_BIN/openclaw"

log_info "npm prefix: $NPM_PREFIX"
log_info "npm global bin: $NPM_GLOBAL_BIN"

# 当前 shell 立即生效
export PATH="$NPM_GLOBAL_BIN:$PATH"
hash -r 2>/dev/null || true
rehash 2>/dev/null || true

# 永久写入 zshrc，避免新终端继续出问题
if [[ -f "$HOME/.zshrc" ]]; then
  if ! grep -Fq "export PATH=\"$NPM_GLOBAL_BIN:\$PATH\"" "$HOME/.zshrc"; then
    echo "export PATH=\"$NPM_GLOBAL_BIN:\$PATH\"" >> "$HOME/.zshrc"
    log_success "已写入 ~/.zshrc"
  fi
else
  echo "export PATH=\"$NPM_GLOBAL_BIN:\$PATH\"" >> "$HOME/.zshrc"
  log_success "已创建 ~/.zshrc 并写入 PATH"
fi

if [[ -x "$OPENCLAW_BIN" ]]; then
  log_success "检测到 OpenClaw: $OPENCLAW_BIN"
else
  log_warn "未检测到 OpenClaw，开始安装..."
  npm install -g openclaw

  export PATH="$NPM_GLOBAL_BIN:$PATH"
  hash -r 2>/dev/null || true
  rehash 2>/dev/null || true

  if [[ ! -x "$OPENCLAW_BIN" ]]; then
    log_error "OpenClaw 安装后仍未找到可执行文件: $OPENCLAW_BIN"
    exit 1
  fi

  log_success "OpenClaw 安装完成: $OPENCLAW_BIN"
fi

log_info "验证 OpenClaw 版本..."
"$OPENCLAW_BIN" --version || true

if lsof -i :18789 >/dev/null 2>&1; then
  log_warn "OpenClaw gateway 已运行 (端口 18789)"
else
  log_info "启动 OpenClaw gateway..."
  nohup "$OPENCLAW_BIN" gateway > "$PROJECT_ROOT/logs/openclaw.log" 2>&1 &

  sleep 5

  if lsof -i :18789 >/dev/null 2>&1; then
    log_success "OpenClaw gateway 启动成功"
  else
    log_error "OpenClaw gateway 启动失败，请检查日志: $PROJECT_ROOT/logs/openclaw.log"
    exit 1
  fi
fi