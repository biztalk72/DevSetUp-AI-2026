#!/usr/bin/env bash
# =============================================================================
# install_ollama.sh — Install Ollama (local LLM runner)
# https://ollama.com/
# =============================================================================
set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/common.sh"

install_ollama() {
  separator
  log_step "Installing Ollama..."
  separator

  if command_exists ollama; then
    log_success "Ollama is already installed: $(ollama --version 2>/dev/null || echo 'installed')"
    return 0
  fi

  ensure_curl
  local os
  os=$(detect_os)

  case "$os" in
    macos)
      ensure_brew
      brew install ollama
      ;;
    linux)
      curl -fsSL https://ollama.com/install.sh | sh
      ;;
    *)
      log_error "Unsupported OS: $os"
      return 1
      ;;
  esac

  if command_exists ollama; then
    log_success "Ollama installed: $(ollama --version 2>/dev/null || echo 'installed')"
    log_info "Run 'ollama serve' to start the server, then 'ollama pull <model>' to download models."
    log_info "Popular models: llama3, codellama, mistral, gemma"
  else
    log_error "Ollama installation failed."
    return 1
  fi
}

# Run if executed directly
if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
  install_ollama
fi
