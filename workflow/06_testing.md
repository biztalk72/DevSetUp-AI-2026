# Step 6: Testing & Debugging — Test with Warp

## Overview
Create test scenarios, execute tests, and debug issues using Warp terminal's AI capabilities.

## Prerequisites
- Warp terminal installed
- Codebase from Step 4-5
- Test framework configured (e.g., Jest, pytest, Go test)

## Process

### 1. Generate Test Scenarios with AI
In Warp, use AI to generate test scenarios:

**Using Warp AI:**
```
Based on docs/prd_final_v3.md and the current codebase,
generate comprehensive test scenarios covering:
1. Unit tests for each module
2. Integration tests for API endpoints
3. Edge cases and error handling
4. Performance benchmarks
```

**Using Claude Code:**
```bash
claude
> Review src/ and generate test files in tests/ directory.
  Cover happy path, error cases, and edge cases.
  Follow the existing test patterns in the codebase.
```

### 2. Create Test Scenario Document
Save the test plan using the template:
```bash
cp templates/test_scenario_template.md docs/test_scenarios.md
# Edit with your specific scenarios
```

### 3. Run Tests
```bash
# Run all tests
npm test           # Node.js
pytest             # Python
go test ./...      # Go

# Run with coverage
npm test -- --coverage
pytest --cov=src/
go test -coverprofile=coverage.out ./...

# Run specific test suite
npm test -- --grep "auth"
pytest tests/test_auth.py -v
go test ./internal/auth/... -v
```

### 4. Debug Failures with AI
When tests fail, use Warp's AI integration:

**Click on error block** → Warp suggests fixes automatically

**Or use Claude Code:**
```bash
claude
> The following test is failing: [paste error]
  Analyze the root cause and suggest a fix.
```

**Common debugging commands:**
```bash
# Debug with verbose output
npm test -- --verbose
pytest -s --tb=long
go test -v -run TestSpecific

# Check logs
tail -f logs/app.log

# Profile performance
npm run test:perf
pytest --benchmark-only
```

### 5. Fix and Verify
```bash
# After fixing, run the specific failing test
npm test -- --testNamePattern "should authenticate user"

# Then run full suite
npm test

# Commit fixes
git add -A
git commit -m "fix: resolve failing auth tests"
```

### 6. CI Integration Check
```bash
# Verify CI would pass
gh pr checks

# Or run CI locally with act (GitHub Actions)
act push
```

## Output
- All tests passing
- Coverage report generated
- Test documentation in `docs/test_scenarios.md`

## Tips
- Use Warp's block navigation (Cmd+Up/Down) to quickly jump between test outputs
- Save common test commands as Warp Drive workflows
- Use `--watch` mode during development for rapid feedback
