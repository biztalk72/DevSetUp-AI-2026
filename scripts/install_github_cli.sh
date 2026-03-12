#!/usr/bin/env bash
# =============================================================================
# install_github_cli.sh — Install GitHub CLI (gh)
# https://cli.github.com/
# =============================================================================
set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/common.sh"

install_github_cli() {
  separator
  log_step "Installing GitHub CLI (gh)..."
  separator

  if command_exists gh; then
    log_success "GitHub CLI is already installed: $(gh --version | head -1)"
    return 0
  fi

  ensure_curl
  local os
  os=$(detect_os)

  case "$os" in
    macos)
      ensure_brew
      brew install gh
      ;;
    linux)
      # Official GitHub CLI apt repository
      sudo mkdir -p -m 755 /etc/apt/keyrings
      curl -fsSL https://cli.github.com/packages/githubcli-archive-keyring.gpg \
        | sudo tee /etc/apt/keyrings/githubcli-archive-keyring.gpg > /dev/null
      sudo chmod go+r /etc/apt/keyrings/githubcli-archive-keyring.gpg
      echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/githubcli-archive-keyring.gpg] https://cli.github.com/packages stable main" \
        | sudo tee /etc/apt/sources.list.d/github-cli.list > /dev/null
      sudo apt-get update
      sudo apt-get install -y gh
      ;;
    *)
      log_error "Unsupported OS: $os"
      return 1
      ;;
  esac

  if command_exists gh; then
    log_success "GitHub CLI installed: $(gh --version | head -1)"
    log_info "Run 'gh auth login' to authenticate."
  else
    log_error "GitHub CLI installation failed."
    return 1
  fi
}

# Run if executed directly
if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
  install_github_cli
fi
