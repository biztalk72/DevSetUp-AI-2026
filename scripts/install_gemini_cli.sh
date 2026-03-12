#!/usr/bin/env bash
# =============================================================================
# install_gemini_cli.sh — Install Google Gemini CLI
# https://github.com/google-gemini/gemini-cli
# =============================================================================
set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/common.sh"

install_gemini_cli() {
  separator
  log_step "Installing Gemini CLI..."
  separator

  if command_exists gemini; then
    log_success "Gemini CLI is already installed: $(gemini --version 2>/dev/null || echo 'installed')"
    return 0
  fi

  # Gemini CLI requires Node.js 18+
  ensure_node

  log_step "Installing Gemini CLI via npm..."
  npm install -g @google/gemini-cli

  if command_exists gemini; then
    log_success "Gemini CLI installed: $(gemini --version 2>/dev/null || echo 'installed')"
    log_info "Authentication options:"
    log_info "  1. Google Account login (free: 60 req/min, 1000 req/day)"
    log_info "  2. API key: export GOOGLE_API_KEY='your-key'"
    log_info "  3. Vertex AI: export GOOGLE_GENAI_USE_VERTEXAI=true"
    log_info "Run 'gemini' to start an interactive session."
  else
    log_error "Gemini CLI installation failed."
    return 1
  fi
}

# Run if executed directly
if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
  install_gemini_cli
fi
