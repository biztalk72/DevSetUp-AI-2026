#!/usr/bin/env bash
# =============================================================================
# common.sh — Shared utility functions for DevSetUp-AI-2026
# =============================================================================

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

# Logging helpers
log_info()    { echo -e "${BLUE}ℹ️  $*${NC}"; }
log_success() { echo -e "${GREEN}✅ $*${NC}"; }
log_warn()    { echo -e "${YELLOW}⚠️  $*${NC}"; }
log_error()   { echo -e "${RED}❌ $*${NC}"; }
log_step()    { echo -e "${CYAN}🔧 $*${NC}"; }

# Separator
separator() {
  echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
}

# Detect OS: returns "macos" or "linux"
detect_os() {
  case "$(uname -s)" in
    Darwin) echo "macos" ;;
    Linux)  echo "linux" ;;
    *)      echo "unknown" ;;
  esac
}

# Detect architecture: returns "arm64" or "x86_64"
detect_arch() {
  case "$(uname -m)" in
    arm64|aarch64) echo "arm64" ;;
    x86_64|amd64)  echo "x86_64" ;;
    *)             echo "unknown" ;;
  esac
}

# Check if a command exists
command_exists() {
  command -v "$1" &>/dev/null
}

# Check if running as root
is_root() {
  [[ $EUID -eq 0 ]]
}

# Ensure Homebrew is installed (macOS/Linux)
ensure_brew() {
  if ! command_exists brew; then
    log_step "Installing Homebrew..."
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    # Add to PATH for current session
    if [[ "$(detect_os)" == "linux" ]]; then
      eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv 2>/dev/null)" || true
    fi
  fi
}

# Ensure Node.js is installed (needed for Gemini CLI)
ensure_node() {
  if ! command_exists node; then
    log_step "Installing Node.js..."
    local os
    os=$(detect_os)
    if [[ "$os" == "macos" ]]; then
      ensure_brew
      brew install node
    elif [[ "$os" == "linux" ]]; then
      curl -fsSL https://deb.nodesource.com/setup_20.x | sudo -E bash -
      sudo apt-get install -y nodejs
    fi
  fi
  local node_version
  node_version=$(node --version 2>/dev/null || echo "none")
  log_info "Node.js version: $node_version"
}

# Ensure curl is available
ensure_curl() {
  if ! command_exists curl; then
    log_step "Installing curl..."
    if [[ "$(detect_os)" == "linux" ]]; then
      sudo apt-get update && sudo apt-get install -y curl
    fi
  fi
}

# Ensure git is available
ensure_git() {
  if ! command_exists git; then
    log_step "Installing git..."
    local os
    os=$(detect_os)
    if [[ "$os" == "macos" ]]; then
      xcode-select --install 2>/dev/null || true
    elif [[ "$os" == "linux" ]]; then
      sudo apt-get update && sudo apt-get install -y git
    fi
  fi
}

# Print tool installation status
print_status() {
  local tool_name="$1"
  local cmd="$2"
  if command_exists "$cmd"; then
    local version
    version=$("$cmd" --version 2>/dev/null | head -1 || echo "installed")
    log_success "$tool_name: $version"
  else
    log_warn "$tool_name: not installed"
  fi
}

# Print summary of all tools
print_summary() {
  separator
  echo -e "${CYAN}📋 Installation Summary${NC}"
  separator
  print_status "GitHub CLI"       "gh"
  print_status "Docker"           "docker"
  print_status "Ollama"           "ollama"
  print_status "Claude Code"      "claude"
  print_status "Gemini CLI"       "gemini"
  print_status "Warp Terminal"    "warp-terminal"
  echo ""
  # GUI apps — check differently
  local os
  os=$(detect_os)
  if [[ "$os" == "macos" ]]; then
    [[ -d "/Applications/Google Antigravity.app" ]] \
      && log_success "Google Antigravity: installed" \
      || log_warn "Google Antigravity: not installed (download from antigravity.google)"
    [[ -d "/Applications/Comet.app" ]] \
      && log_success "Perplexity Comet: installed" \
      || log_warn "Perplexity Comet: not installed (download from perplexity.ai/comet)"
  else
    log_info "Google Antigravity: check manually (GUI IDE)"
    log_info "Perplexity Comet: check manually (GUI browser)"
  fi
  separator
}
