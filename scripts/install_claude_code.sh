#!/usr/bin/env bash
# =============================================================================
# install_claude_code.sh — Install Claude Code CLI
# https://code.claude.com/docs/en/setup
# =============================================================================
set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/common.sh"

install_claude_code() {
  separator
  log_step "Installing Claude Code..."
  separator

  if command_exists claude; then
    log_success "Claude Code is already installed: $(claude --version 2>/dev/null || echo 'installed')"
    return 0
  fi

  ensure_curl
  local os
  os=$(detect_os)

  case "$os" in
    macos)
      # Native installer (recommended — no Node.js required)
      curl -fsSL https://claude.ai/install.sh | bash
      ;;
    linux)
      # Native installer for Linux
      curl -fsSL https://claude.ai/install.sh | bash
      ;;
    *)
      log_error "Unsupported OS: $os"
      return 1
      ;;
  esac

  # Refresh PATH to pick up new binary
  export PATH="$HOME/.claude/bin:$PATH"

  if command_exists claude; then
    log_success "Claude Code installed: $(claude --version 2>/dev/null || echo 'installed')"
    log_info "Run 'claude' to start and follow browser prompts to authenticate."
    log_info "Requires: Pro, Max, Teams, Enterprise, or Console account."
  else
    log_warn "Claude Code binary not found in PATH."
    log_info "You may need to restart your shell or add ~/.claude/bin to PATH."
  fi
}

# Run if executed directly
if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
  install_claude_code
fi
