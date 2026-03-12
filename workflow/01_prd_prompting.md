# Step 1: PRD Prompting — Create PRD with Claude App (macOS)

## Overview
Use the Claude desktop app on macOS to create an initial Product Requirements Document (PRD) from your idea through natural language conversation.

## Prerequisites
- Claude desktop app installed on Mac (download from [claude.ai/download](https://claude.ai/download))
- Active Claude Pro/Max subscription

## Process

### 1. Prepare Your Idea
Before opening Claude, gather:
- **Problem statement**: What problem are you solving?
- **Target users**: Who will use this?
- **Key features**: Top 3-5 features you envision
- **Technical constraints**: Any specific tech stack, platform, or performance requirements

### 2. Prompt Claude for PRD Generation
Open Claude desktop app and use this structured prompt:

```
I need you to create a Product Requirements Document (PRD) for the following project:

**Project Name**: [Your Project Name]
**Problem**: [Describe the problem]
**Target Users**: [Who are the users]
**Key Features**:
1. [Feature 1]
2. [Feature 2]
3. [Feature 3]

Please create a comprehensive PRD that includes:
- Executive Summary
- Problem Statement
- Goals and Non-Goals
- User Stories
- Functional Requirements
- Non-Functional Requirements
- Technical Architecture (high-level)
- Success Metrics
- Timeline and Milestones
- Risks and Mitigations

Use the markdown format. Be specific and actionable.
```

### 3. Iterate on the Draft
Ask Claude to refine specific sections:
- "Expand the user stories with acceptance criteria"
- "Add API endpoint specifications to the technical architecture"
- "Include edge cases in the functional requirements"

### 4. Export the PRD
- Copy the generated PRD markdown
- Save as `docs/prd_draft_v1.md` in your project repository
- Commit: `git add docs/ && git commit -m "feat: add initial PRD draft v1"`

## Output
- `docs/prd_draft_v1.md` — Initial PRD ready for refinement in Step 2

## Tips
- Be specific about your tech stack preferences (React, Python, Go, etc.)
- Include example data/scenarios for complex features
- Ask Claude to identify potential architectural risks early
