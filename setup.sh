#!/usr/bin/env bash
# =============================================================================
# DevSetUp-AI-2026 — Master Setup Script
# Batch install all AI development tools with a single command.
#
# Usage:
#   ./setup.sh              # Interactive mode — select tools to install
#   ./setup.sh --all        # Install everything
#   ./setup.sh --only gh docker ollama   # Install specific tools
#   ./setup.sh --status     # Show installation status of all tools
#   ./setup.sh --help       # Show help
# =============================================================================
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/scripts/common.sh"

VERSION="1.0.0"

# Available tools (order matters for dependency resolution)
TOOLS=(gh docker ollama claude-code gemini-cli antigravity warp comet)

# Map tool names to install scripts
declare -A INSTALL_SCRIPTS=(
  [gh]="$SCRIPT_DIR/scripts/install_github_cli.sh"
  [docker]="$SCRIPT_DIR/scripts/install_docker.sh"
  [ollama]="$SCRIPT_DIR/scripts/install_ollama.sh"
  [claude-code]="$SCRIPT_DIR/scripts/install_claude_code.sh"
  [gemini-cli]="$SCRIPT_DIR/scripts/install_gemini_cli.sh"
  [antigravity]="$SCRIPT_DIR/scripts/install_antigravity.sh"
  [warp]="$SCRIPT_DIR/scripts/install_warp.sh"
  [comet]="$SCRIPT_DIR/scripts/install_comet.sh"
)

# Map tool names to install functions
declare -A INSTALL_FUNCTIONS=(
  [gh]="install_github_cli"
  [docker]="install_docker"
  [ollama]="install_ollama"
  [claude-code]="install_claude_code"
  [gemini-cli]="install_gemini_cli"
  [antigravity]="install_antigravity"
  [warp]="install_warp"
  [comet]="install_comet"
)

# Tool descriptions
declare -A TOOL_DESCRIPTIONS=(
  [gh]="GitHub CLI — manage repos, PRs, issues from terminal"
  [docker]="Docker — containerization platform"
  [ollama]="Ollama — run LLMs locally (llama3, codellama, etc.)"
  [claude-code]="Claude Code — Anthropic's AI coding agent (terminal)"
  [gemini-cli]="Gemini CLI — Google's AI agent in terminal"
  [antigravity]="Google Antigravity — agent-first IDE (Gemini 3)"
  [warp]="Warp — modern AI-powered terminal"
  [comet]="Perplexity Comet — AI-native browser"
)

show_banner() {
  echo ""
  echo -e "${CYAN}╔══════════════════════════════════════════════════════════════╗${NC}"
  echo -e "${CYAN}║           🚀 DevSetUp-AI-2026  v${VERSION}                       ║${NC}"
  echo -e "${CYAN}║       AI Development Environment — Batch Setup              ║${NC}"
  echo -e "${CYAN}╚══════════════════════════════════════════════════════════════╝${NC}"
  echo ""
  log_info "OS: $(detect_os) | Arch: $(detect_arch)"
  echo ""
}

show_help() {
  show_banner
  echo "Usage: ./setup.sh [OPTIONS]"
  echo ""
  echo "Options:"
  echo "  --all             Install all tools"
  echo "  --only <tools>    Install specific tools (space-separated)"
  echo "  --status          Show installation status"
  echo "  --list            List available tools"
  echo "  --help            Show this help message"
  echo ""
  echo "Available tools:"
  for tool in "${TOOLS[@]}"; do
    echo "  ${tool}$(printf '%*s' $((16 - ${#tool})) '')${TOOL_DESCRIPTIONS[$tool]}"
  done
  echo ""
  echo "Examples:"
  echo "  ./setup.sh --all"
  echo "  ./setup.sh --only gh docker warp"
  echo "  ./setup.sh --only claude-code gemini-cli"
  echo ""
}

install_tool() {
  local tool="$1"
  local script="${INSTALL_SCRIPTS[$tool]:-}"
  local func="${INSTALL_FUNCTIONS[$tool]:-}"

  if [[ -z "$script" || -z "$func" ]]; then
    log_error "Unknown tool: $tool"
    return 1
  fi

  source "$script"
  "$func"
}

install_selected() {
  local tools_to_install=("$@")
  local total=${#tools_to_install[@]}
  local current=0
  local failed=()

  echo ""
  log_info "Installing $total tool(s): ${tools_to_install[*]}"
  echo ""

  for tool in "${tools_to_install[@]}"; do
    current=$((current + 1))
    echo ""
    log_info "[$current/$total] $tool — ${TOOL_DESCRIPTIONS[$tool]:-}"
    if ! install_tool "$tool"; then
      failed+=("$tool")
      log_error "Failed to install: $tool"
    fi
  done

  echo ""
  separator
  if [[ ${#failed[@]} -eq 0 ]]; then
    log_success "All $total tools processed successfully!"
  else
    log_warn "Completed with ${#failed[@]} failure(s): ${failed[*]}"
  fi
  separator
}

interactive_mode() {
  echo "Select tools to install (enter numbers separated by spaces):"
  echo ""
  for i in "${!TOOLS[@]}"; do
    local num=$((i + 1))
    echo "  $num) ${TOOLS[$i]}$(printf '%*s' $((16 - ${#TOOLS[$i]})) '')${TOOL_DESCRIPTIONS[${TOOLS[$i]}]}"
  done
  echo "  a) All tools"
  echo "  q) Quit"
  echo ""
  read -rp "Your choice: " choice

  if [[ "$choice" == "q" ]]; then
    log_info "Exiting."
    exit 0
  fi

  if [[ "$choice" == "a" ]]; then
    install_selected "${TOOLS[@]}"
    return
  fi

  local selected=()
  for num in $choice; do
    local idx=$((num - 1))
    if [[ $idx -ge 0 && $idx -lt ${#TOOLS[@]} ]]; then
      selected+=("${TOOLS[$idx]}")
    else
      log_warn "Invalid selection: $num"
    fi
  done

  if [[ ${#selected[@]} -gt 0 ]]; then
    install_selected "${selected[@]}"
  else
    log_error "No valid tools selected."
    exit 1
  fi
}

# =============================================================================
# Main
# =============================================================================
main() {
  show_banner

  # Ensure basic prerequisites
  ensure_curl
  ensure_git

  case "${1:-}" in
    --help|-h)
      show_help
      ;;
    --all|-a)
      install_selected "${TOOLS[@]}"
      print_summary
      ;;
    --only|-o)
      shift
      if [[ $# -eq 0 ]]; then
        log_error "No tools specified. Use --list to see available tools."
        exit 1
      fi
      install_selected "$@"
      print_summary
      ;;
    --status|-s)
      print_summary
      ;;
    --list|-l)
      echo "Available tools:"
      for tool in "${TOOLS[@]}"; do
        echo "  $tool"
      done
      ;;
    "")
      interactive_mode
      print_summary
      ;;
    *)
      log_error "Unknown option: $1"
      show_help
      exit 1
      ;;
  esac
}

main "$@"
