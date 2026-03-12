#!/usr/bin/env bash
# =============================================================================
# install_antigravity.sh — Install Google Antigravity IDE
# https://antigravity.google/download
# =============================================================================
set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/common.sh"

ANTIGRAVITY_URL="https://antigravity.google/download"

install_antigravity() {
  separator
  log_step "Installing Google Antigravity IDE..."
  separator

  local os
  os=$(detect_os)

  case "$os" in
    macos)
      if [[ -d "/Applications/Google Antigravity.app" ]]; then
        log_success "Google Antigravity is already installed."
        return 0
      fi
      ensure_brew
      # Try Homebrew cask first, fall back to manual download
      if brew install --cask google-antigravity 2>/dev/null; then
        log_success "Google Antigravity installed via Homebrew."
      else
        log_info "Homebrew cask not available. Opening download page..."
        open "$ANTIGRAVITY_URL" 2>/dev/null || true
        log_info "Please download and install manually from: $ANTIGRAVITY_URL"
      fi
      ;;
    linux)
      # Antigravity is a GUI IDE — check for common install locations
      if command_exists antigravity || [[ -f "/usr/bin/antigravity" ]]; then
        log_success "Google Antigravity is already installed."
        return 0
      fi
      log_info "Google Antigravity IDE for Linux:"
      log_info "  Download from: $ANTIGRAVITY_URL"
      log_info "  Supports: Ubuntu, Fedora, and other major distributions"
      log_info ""
      log_info "After download:"
      log_info "  .deb: sudo dpkg -i antigravity_*.deb && sudo apt-get install -f"
      log_info "  .rpm: sudo rpm -i antigravity_*.rpm"
      log_info "  .tar.gz: extract and run ./antigravity"

      # Attempt automatic download if wget/curl available
      ensure_curl
      log_info ""
      log_info "Opening download page..."
      xdg-open "$ANTIGRAVITY_URL" 2>/dev/null || log_info "Visit: $ANTIGRAVITY_URL"
      ;;
    *)
      log_error "Unsupported OS: $os"
      return 1
      ;;
  esac

  log_info ""
  log_info "Google Antigravity features:"
  log_info "  - Agent-first IDE (VS Code fork) powered by Gemini 3 Pro"
  log_info "  - Editor View + Manager View for multi-agent orchestration"
  log_info "  - Free during public preview"
}

# Run if executed directly
if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
  install_antigravity
fi
