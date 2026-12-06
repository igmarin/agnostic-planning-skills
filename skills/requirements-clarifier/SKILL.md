---
name: requirements-clarifier
type: atomic
license: MIT
description: >
  Use when a request is vague and needs scope, user stories, or
  acceptance criteria. Output requirements only — no implementation
  code.
  Trigger words: clarify, requirements, spec, define, scope this,
  refine, unclear task.
metadata:
  version: 1.0.0
  user-invocable: "true"
  output: Clarified requirements with user stories, acceptance criteria, edge cases, open questions
  constraints: "NO CODE — produces requirements only."
---
# Requirements Clarifier

Transform vague or incomplete task descriptions into precise, actionable specifications.

## HARD-GATE

- No code, no implementation, no editing of files.
- Output clarified requirements as structured text.
- If asked for implementation, respond: "I produce requirements, not code."

## Core Process

1. Analyze the request — identify what is stated, implied, and missing. If the user names a pre-plan, or a `tasks/preplan-*.md` file describes this same request, treat its scope in effect, constraints, non-goals, and success measure as answered, ask only about what it leaves open, and list its open risks under Open Questions. Do not reuse a pre-plan written for another idea; when unsure which one applies, ask.
2. Ask clarifying questions about:
   - Target users, success criteria, dependencies, constraints, out-of-scope boundaries.
3. Structure output using template:

```markdown
## Clarified Requirements

### Summary
One-paragraph synthesis.

### Scope
**In scope:** bullet list.
**Out of scope:** bullet list.

### User Stories
- As a [user], I want [goal] so that [benefit]. *(Priority: P0/P1/P2)*

### Acceptance Criteria
**Story: [title]**
- [ ] Given [context] when [action] then [expected result]

### Edge Cases & Constraints
- Technical, business, behavioral.

### Open Questions
1. …
```

4. Validate: can an engineer build it? can QA write tests? are at least 3 edge cases identified?

## Guidelines

- Use testable, verifiable acceptance criteria (Given/When/Then).
- State what is out of scope clearly.
- Identify at least 3 edge cases.
- No implementation details.

## Integration

- **idea-preplan-interrogator** before clarification, when the idea itself is still undecided. When a pre-plan exists, copy its Document Rejection Criteria (headed `### Rejection Criteria` in older pre-plans) unchanged under a `### Document Rejection Criteria` heading at the end of the output, so `create-prd` and `review-prd` receive them.
- **create-prd** after clarification
- The `product-owner` intent in `work-router` can focus discovery goals; `requirements-clarifier` owns the clarification output.
