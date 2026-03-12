#!/usr/bin/env bash
# =============================================================================
# install_docker.sh — Install Docker
# https://docs.docker.com/engine/install/
# =============================================================================
set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/common.sh"

install_docker() {
  separator
  log_step "Installing Docker..."
  separator

  if command_exists docker; then
    log_success "Docker is already installed: $(docker --version)"
    return 0
  fi

  ensure_curl
  local os
  os=$(detect_os)

  case "$os" in
    macos)
      ensure_brew
      log_step "Installing Docker Desktop via Homebrew..."
      brew install --cask docker
      log_info "Open Docker Desktop from Applications to complete setup."
      ;;
    linux)
      log_step "Installing Docker Engine on Linux..."
      # Remove old versions
      sudo apt-get remove -y docker docker-engine docker.io containerd runc 2>/dev/null || true

      # Install prerequisites
      sudo apt-get update
      sudo apt-get install -y ca-certificates curl gnupg lsb-release

      # Add Docker GPG key
      sudo install -m 0755 -d /etc/apt/keyrings
      curl -fsSL https://download.docker.com/linux/ubuntu/gpg \
        | sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg
      sudo chmod a+r /etc/apt/keyrings/docker.gpg

      # Add Docker repository
      echo \
        "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/ubuntu \
        $(. /etc/os-release && echo "$VERSION_CODENAME") stable" \
        | sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

      # Install Docker Engine
      sudo apt-get update
      sudo apt-get install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

      # Add current user to docker group (avoids sudo for docker commands)
      sudo usermod -aG docker "${USER}" 2>/dev/null || true
      log_info "Log out and back in for docker group membership to take effect."
      ;;
    *)
      log_error "Unsupported OS: $os"
      return 1
      ;;
  esac

  if command_exists docker; then
    log_success "Docker installed: $(docker --version)"
  else
    log_warn "Docker binary not yet in PATH. You may need to start Docker Desktop or re-login."
  fi
}

# Run if executed directly
if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
  install_docker
fi
