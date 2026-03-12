# Step 5: Commit & PR — Push to Local and GitHub Repos

## Overview
Commit code changes and create pull requests using Git and GitHub CLI for code review and collaboration.

## Prerequisites
- GitHub CLI installed and authenticated (`gh auth login`)
- Git configured with user name and email
- Working codebase from Step 4

## Process

### 1. Review Changes
```bash
# Check status
git status

# Review diff
git diff

# Review staged changes
git diff --cached
```

### 2. Stage and Commit
Follow conventional commit format:
```bash
# Stage all changes
git add -A

# Or stage specific files
git add src/auth/ src/models/user.py

# Commit with conventional message
git commit -m "feat: implement user authentication module

- Add JWT token generation and validation
- Create user registration and login endpoints
- Add password hashing with bcrypt
- Include rate limiting middleware"
```

### 3. Create Feature Branch (if not already)
```bash
# Create and switch to feature branch
git checkout -b feat/user-authentication

# Push to remote
git push -u origin feat/user-authentication
```

### 4. Create Pull Request with GitHub CLI
```bash
gh pr create \
  --title "feat: implement user authentication" \
  --body "## Summary
Implements the user authentication module as specified in the PRD.

## Changes
- JWT-based auth flow
- Registration and login API endpoints
- Password hashing and validation
- Rate limiting

## Testing
- Unit tests: \`npm test -- --grep auth\`
- Integration tests: \`npm run test:integration\`

## Related
- PRD: docs/prd_final_v3.md (Section 4.1)" \
  --base main \
  --assignee @me
```

### 5. Request Review
```bash
# Add reviewers
gh pr edit --add-reviewer teammate1,teammate2

# Check PR status
gh pr status

# View PR in browser
gh pr view --web
```

### 6. Address Review Comments
```bash
# Fetch latest comments
gh pr review --comments

# Make changes, commit, and push
git add -A
git commit -m "fix: address PR review feedback"
git push
```

### 7. Merge
```bash
# Merge PR (squash recommended for clean history)
gh pr merge --squash --delete-branch
```

## Git Commit Convention
```
<type>(<scope>): <description>

Types: feat, fix, docs, style, refactor, test, chore, ci
Scope: module/component name (optional)
```

## Output
- Merged PR with clean commit history
- Updated main branch with new feature

## Tips
- Use `gh pr create --fill` to auto-fill title/body from commits
- Use `gh pr checks` to verify CI status before merging
- Set up branch protection rules in GitHub repo settings
