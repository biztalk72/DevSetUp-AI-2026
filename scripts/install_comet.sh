#!/usr/bin/env bash
# =============================================================================
# install_comet.sh — Install Perplexity Comet Browser
# https://www.perplexity.ai/comet
# =============================================================================
set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/common.sh"

COMET_URL="https://www.perplexity.ai/download-comet"

install_comet() {
  separator
  log_step "Installing Perplexity Comet Browser..."
  separator

  local os
  os=$(detect_os)

  case "$os" in
    macos)
      if [[ -d "/Applications/Comet.app" ]]; then
        log_success "Perplexity Comet is already installed."
        return 0
      fi
      ensure_brew
      # Try Homebrew cask first
      if brew install --cask comet-browser 2>/dev/null; then
        log_success "Comet Browser installed via Homebrew."
      else
        log_info "Opening Comet download page..."
        open "$COMET_URL" 2>/dev/null || true
        log_info "Download and install manually from: $COMET_URL"
      fi
      ;;
    linux)
      log_warn "Perplexity Comet Browser has limited Linux support."
      log_info "Current availability: Windows and macOS (native)"
      log_info "Linux: Check for updates at $COMET_URL"
      log_info ""
      log_info "Alternative: Use Perplexity AI in any browser at https://www.perplexity.ai/"

      # Try to open the download page
      xdg-open "$COMET_URL" 2>/dev/null || log_info "Visit: $COMET_URL"
      ;;
    *)
      log_error "Unsupported OS: $os"
      return 1
      ;;
  esac

  log_info ""
  log_info "Perplexity Comet features:"
  log_info "  - AI-native Chromium-based browser"
  log_info "  - Built-in AI assistant for page summarization"
  log_info "  - Multi-tab comparison and smart search"
  log_info "  - Chrome extension compatible"
  log_info "  - Free tier available (Pro for advanced features)"
}

# Run if executed directly
if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
  install_comet
fi
