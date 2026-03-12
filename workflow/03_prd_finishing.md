# Step 3: PRD Finishing — Finalize PRD with Claude Code

## Overview
Use Claude Code CLI to perform a final consistency check and produce a production-ready PRD.

## Prerequisites
- Claude Code installed (`curl -fsSL https://claude.ai/install.sh | bash`)
- Authenticated with Anthropic account
- Refined PRD from Step 2 at `docs/prd_refined_v2.md`

## Process

### 1. Start Claude Code in Project Directory
```bash
cd your-project/
claude
```

### 2. Final Consistency Review
```
Review docs/prd_refined_v2.md and:
1. Check for internal consistency across all sections
2. Ensure all user stories have clear acceptance criteria
3. Verify technical requirements align with architecture
4. Ensure success metrics are measurable and time-bound
5. Check that risks have concrete mitigation strategies
```

### 3. Generate Implementation Checklist
```
From docs/prd_refined_v2.md, create an implementation checklist at
docs/implementation_checklist.md that breaks down the PRD into:
1. Sprint-sized tasks (2-week sprints)
2. Dependencies between tasks
3. Priority levels (P0/P1/P2)
4. Estimated effort (story points or hours)
```

### 4. Create Technical Specifications
```
From the PRD, generate:
1. docs/api_spec.md — API endpoint specifications
2. docs/data_model.md — Database schema and relationships
3. docs/architecture.md — System architecture diagram (mermaid)
```

### 5. Finalize and Commit
```
Consolidate all changes into docs/prd_final_v3.md.
Ensure it is self-contained and ready for a developer to implement from.
```

```bash
git add docs/
git commit -m "feat: finalize PRD with implementation specs"
```

## Output
- `docs/prd_final_v3.md` — Production-ready PRD
- `docs/implementation_checklist.md` — Sprint-ready task breakdown
- `docs/api_spec.md` — API specifications
- `docs/data_model.md` — Data model documentation
- `docs/architecture.md` — Architecture diagrams

## Tips
- Claude Code can directly edit files — let it update the PRD in place
- Use `/cost` to monitor token usage during long reviews
- Ask Claude to flag any assumptions that need stakeholder validation
