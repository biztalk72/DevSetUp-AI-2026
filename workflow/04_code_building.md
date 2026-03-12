# Step 4: Code Building — Implement with Warp CLI

## Overview
Use Warp terminal with its built-in AI agent (Oz) and/or other AI coding agents to implement the codebase from the finalized PRD.

## Prerequisites
- Warp terminal installed
- Final PRD at `docs/prd_final_v3.md`
- Implementation checklist at `docs/implementation_checklist.md`
- Git repository initialized

## Process

### 1. Set Up Project Structure
In Warp, use the AI assistant (Cmd+I or Ctrl+I):
```
Based on docs/prd_final_v3.md, create the initial project structure
with appropriate directories, configuration files, and boilerplate.
```

### 2. Implement Feature by Feature
Follow the implementation checklist and work through each sprint:

**Using Warp's Oz Agent:**
```
Implement [Feature Name] as described in docs/prd_final_v3.md section X.
Follow the API spec in docs/api_spec.md and data model in docs/data_model.md.
```

**Using Claude Code within Warp:**
```bash
claude
> Implement the user authentication module based on docs/prd_final_v3.md
```

**Using Gemini CLI within Warp:**
```bash
gemini
> Create the database migration files for the schema in docs/data_model.md
```

### 3. Warp Workflow Tips
- **Blocks**: Each command output is a block — easily copy/share errors
- **AI Error Fix**: Click on error blocks to get AI-suggested fixes
- **Warp Drive**: Save frequently used commands as workflows
- **Multiple Tabs**: Run server + tests + agent in parallel tabs

### 4. Code Quality Checks
After each feature implementation:
```bash
# Lint
npm run lint       # or: ruff check . / golangci-lint run

# Type check
npm run typecheck  # or: mypy . / go vet ./...

# Format
npm run format     # or: black . / gofmt -w .
```

### 5. Commit Progress
```bash
git add -A
git commit -m "feat: implement [feature-name]"
```

## Output
- Working codebase with features implemented per PRD
- Clean git history with feature-level commits

## Tips
- Use Warp's split pane to monitor server logs while coding
- Leverage Warp AI to explain unfamiliar error messages
- Save complex build commands as Warp workflows for reuse
