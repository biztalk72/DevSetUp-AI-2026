# DevSetUp-AI-2026

> Batch setup for an AI-powered development environment — install 8 tools with a single command and follow a 7-step AI-driven development workflow.

## Quick Start

```bash
# Clone the repo
git clone https://github.com/biztalk72/DevSetUp-AI-2026.git
cd DevSetUp-AI-2026

# Install all tools at once
chmod +x setup.sh
./setup.sh --all

# Or install specific tools
./setup.sh --only gh docker warp claude-code

# Or use interactive mode
./setup.sh

# Check installation status
./setup.sh --status
```

## Tools Installed

| Tool | Purpose | Platform |
|------|---------|----------|
| **GitHub CLI** (`gh`) | Repos, PRs, issues from terminal | macOS, Linux |
| **Docker** | Container platform | macOS, Linux |
| **Ollama** | Run LLMs locally (llama3, codellama) | macOS, Linux |
| **Claude Code** | Anthropic AI coding agent (CLI) | macOS, Linux |
| **Gemini CLI** | Google AI agent in terminal | macOS, Linux |
| **Google Antigravity** | Agent-first IDE (Gemini 3 Pro) | macOS, Linux, Windows |
| **Warp** | Modern AI-powered terminal | macOS, Linux |
| **Perplexity Comet** | AI-native browser | macOS, Windows |

## 7-Step AI Development Workflow

```
┌─────────────────────────────────────────────────────────────────────┐
│                    AI Development Lifecycle                         │
├──────┬──────────────────────────────┬──────────────────────────────┤
│ Step │ Phase                        │ Tool                         │
├──────┼──────────────────────────────┼──────────────────────────────┤
│  1   │ PRD Prompting                │ Claude App (macOS Desktop)   │
│  2   │ PRD Refining                 │ Gemini CLI                   │
│  3   │ PRD Finishing                │ Claude Code                  │
│  4   │ Code Building                │ Warp Terminal + AI agents    │
│  5   │ Commit & PR                  │ Git + GitHub CLI             │
│  6   │ Testing & Debugging          │ Warp Terminal + AI agents    │
│  7   │ Run                          │ Docker / Native              │
└──────┴──────────────────────────────┴──────────────────────────────┘
```

### Workflow Guides
Detailed step-by-step guides for each phase:

1. [PRD Prompting](workflow/01_prd_prompting.md) — Create initial PRD with Claude
2. [PRD Refining](workflow/02_prd_refining.md) — Technical review with Gemini
3. [PRD Finishing](workflow/03_prd_finishing.md) — Finalize with Claude Code
4. [Code Building](workflow/04_code_building.md) — Implement with Warp
5. [Commit & PR](workflow/05_commit_pr.md) — Version control with `gh`
6. [Testing](workflow/06_testing.md) — Test and debug with Warp
7. [Run](workflow/07_run.md) — Deploy with Docker or native

## Project Structure

```
DevSetUp-AI-2026/
├── README.md                      # This file
├── setup.sh                       # Master setup script
├── scripts/
│   ├── common.sh                  # Shared utilities
│   ├── install_github_cli.sh      # GitHub CLI
│   ├── install_docker.sh          # Docker
│   ├── install_ollama.sh          # Ollama
│   ├── install_claude_code.sh     # Claude Code
│   ├── install_gemini_cli.sh      # Gemini CLI
│   ├── install_antigravity.sh     # Google Antigravity
│   ├── install_warp.sh            # Warp terminal
│   └── install_comet.sh           # Perplexity Comet
├── config/
│   ├── .env.example               # API keys template
│   └── workflow.yaml              # Workflow definition
├── workflow/                      # Step-by-step guides (1-7)
└── templates/
    ├── prd_template.md            # PRD template
    └── test_scenario_template.md  # Test scenario template
```

## Configuration

### API Keys
```bash
cp config/.env.example .env
# Edit .env with your actual keys
```

| Service | Key | How to Get |
|---------|-----|------------|
| GitHub | `GITHUB_TOKEN` | `gh auth login` (interactive) |
| Claude | `ANTHROPIC_API_KEY` | [console.anthropic.com](https://console.anthropic.com) or OAuth |
| Gemini | `GOOGLE_API_KEY` | [Google AI Studio](https://aistudio.google.com) or Google login |
| Ollama | N/A | Local — no API key needed |
| Warp | N/A | Browser-based account signup |

## Requirements

### macOS
- macOS 10.14+ (Mojave or later)
- Homebrew (auto-installed if missing)
- Node.js 18+ (auto-installed for Gemini CLI)

### Linux (Ubuntu/Debian)
- Ubuntu 20.04+ or Debian 10+
- `sudo` access for package installation
- Node.js 18+ (auto-installed for Gemini CLI)

## Usage Examples

```bash
# Install only CLI tools (headless server)
./setup.sh --only gh docker ollama claude-code gemini-cli

# Install only GUI apps (desktop workstation)
./setup.sh --only antigravity warp comet

# Check what's installed
./setup.sh --status

# List available tools
./setup.sh --list

# Run individual install scripts
bash scripts/install_ollama.sh
bash scripts/install_claude_code.sh
```

## Templates

- **[PRD Template](templates/prd_template.md)** — Start your Product Requirements Document
- **[Test Scenario Template](templates/test_scenario_template.md)** — Structured test planning

## License

MIT

---

*Built with [Warp Oz](https://www.warp.dev/oz) — AI-powered development environment setup*
