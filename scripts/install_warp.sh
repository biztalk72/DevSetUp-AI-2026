#!/usr/bin/env bash
# =============================================================================
# install_warp.sh — Install Warp Terminal
# https://www.warp.dev/
# =============================================================================
set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/common.sh"

install_warp() {
  separator
  log_step "Installing Warp Terminal..."
  separator

  local os
  os=$(detect_os)

  case "$os" in
    macos)
      if [[ -d "/Applications/Warp.app" ]]; then
        log_success "Warp is already installed."
        return 0
      fi
      ensure_brew
      brew install --cask warp
      log_success "Warp installed. Open from Applications."
      ;;
    linux)
      if command_exists warp-terminal; then
        log_success "Warp is already installed."
        return 0
      fi

      ensure_curl

      log_step "Adding Warp repository..."
      sudo apt-get install -y wget gpg

      wget -qO- https://releases.warp.dev/linux/keys/warp.asc \
        | gpg --dearmor > /tmp/warpdotdev.gpg
      sudo install -D -o root -g root -m 644 /tmp/warpdotdev.gpg \
        /etc/apt/keyrings/warpdotdev.gpg

      echo "deb [arch=amd64 signed-by=/etc/apt/keyrings/warpdotdev.gpg] https://releases.warp.dev/linux/deb stable main" \
        | sudo tee /etc/apt/sources.list.d/warpdotdev.list > /dev/null

      rm -f /tmp/warpdotdev.gpg

      sudo apt-get update
      sudo apt-get install -y warp-terminal

      log_success "Warp Terminal installed."
      log_info "Launch with 'warp-terminal' or find it in your desktop environment."
      ;;
    *)
      log_error "Unsupported OS: $os"
      return 1
      ;;
  esac

  log_info ""
  log_info "Warp features:"
  log_info "  - Modern terminal with AI (Oz agent)"
  log_info "  - Supports Claude Code, Codex, Gemini CLI as coding agents"
  log_info "  - Warp Drive for shared workflows"
  log_info "  - Create account at: https://www.warp.dev/"
}

# Run if executed directly
if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
  install_warp
fi
