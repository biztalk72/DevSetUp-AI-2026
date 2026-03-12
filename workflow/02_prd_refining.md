# Step 2: PRD Refining — Enhance PRD with Google Gemini CLI

## Overview
Use Gemini CLI to refine and expand the draft PRD with technical depth, alternative perspectives, and cross-validation.

## Prerequisites
- Gemini CLI installed (`npm install -g @google/gemini-cli`)
- Authenticated with Google account or API key
- Draft PRD from Step 1 saved as `docs/prd_draft_v1.md`

## Process

### 1. Load PRD into Gemini CLI
```bash
cd your-project/
gemini
```

In the Gemini session:
```
Read the file docs/prd_draft_v1.md and analyze it for completeness,
technical feasibility, and potential gaps.
```

### 2. Technical Architecture Review
```
Based on the PRD in docs/prd_draft_v1.md:
1. Evaluate the proposed technical architecture
2. Suggest specific technology choices with justification
3. Identify scalability bottlenecks
4. Recommend database schema design
5. Propose API contract specifications (OpenAPI format)
```

### 3. Add Missing Sections
```
Review the PRD and add:
1. Detailed data models with field types
2. Authentication and authorization flow
3. Error handling strategy
4. Performance benchmarks and SLAs
5. Deployment architecture (Docker/K8s)
6. CI/CD pipeline requirements
```

### 4. Cross-Validate Requirements
```
Check the PRD for:
1. Contradictions between requirements
2. Missing edge cases
3. Ambiguous acceptance criteria
4. Security vulnerabilities in the proposed design
5. Accessibility compliance gaps (WCAG 2.1)
```

### 5. Save Refined PRD
```
Save the refined version to docs/prd_refined_v2.md
```

Then commit:
```bash
git add docs/prd_refined_v2.md
git commit -m "feat: refine PRD with Gemini technical review"
```

## Output
- `docs/prd_refined_v2.md` — Technically detailed PRD ready for final review in Step 3

## Tips
- Gemini excels at web-search-augmented analysis — ask it to check for similar projects
- Use `/tools` in Gemini CLI to see available capabilities
- For large PRDs, break the review into sections for better focus
