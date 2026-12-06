---
name: idea-preplan-interrogator
type: atomic
license: MIT
description: >
  Use when the user has a raw idea for a product, system, or architecture
  and wants it pressure-tested before any requirements, PRD, ARD, or
  research exist. Asks questions and writes a pre-plan only — no
  solutions, no code.
  Trigger words: pre-plan, interrogate my idea, grill me, pressure-test,
  poke holes, is this worth building.
metadata:
  version: 1.0.0
  user-invocable: "true"
  output: Pre-plan with verdict, brief, open risks, rejection criteria, and a handoff
---
# Idea Pre-Plan Interrogator

Turn a raw idea into a one-page pre-plan by questioning it before proposing anything.

This skill decides whether an idea is worth specifying and what it is. When the request is already decided and needs user stories and acceptance criteria, use `requirements-clarifier`.

## HARD-GATE

- No solution, design, or architecture at any step. The only judgment you give is the verdict.
- No praise. Restate answers neutrally. When the user disagrees, change your position only for a new fact or a new argument, and name it.

## Core Process

1. **Read first.** Read whatever is available: the repository, linked documents, earlier messages. Ask only what they do not answer. Restate the idea in 1 to 2 neutral sentences.
2. **Interrogate.** Each turn, ask 2 to 4 questions about the weakest uncovered item in the coverage table. Push vague words ("fast", "scalable", "simple") until the answer is a number or a named limit. Name any contradiction between two answers. If the user asks what you think, say which answer is weakest and why.
3. **Propose the exit.** When every item is covered, recap in 3 to 5 bullets and propose moving on. The user can also end the interview early or keep going; items still uncovered go into the pre-plan as open risks.
4. **State the verdict.** Pick one and tell the user before going on:
   - **Don't build** when no problem or no user was established, or the most likely failure costs more than the success measure is worth.
   - **Narrow** when the constraints cannot hold the stated scope, or when the most costly failure outweighs the success measure and the user has not said how it is prevented or contained. Name the smaller scope that fits the constraints or removes that failure. If no such scope exists, the verdict is "Don't build".
   - **Proceed** otherwise.
5. **Target and rejection criteria, one turn.** Skip this step on "Don't build". Ask which document the pre-plan feeds: a PRD, an ARD (Architecture Requirements Document), or deep research. In the same turn ask what would make the user reject that document. Turn each answer into a testable check: "be thorough" becomes "compares at least two options with cost and failure modes". If the user gives no criteria, write "Not defined" under Rejection Criteria.
6. **Write the pre-plan.** Fill in the template and save it to `tasks/preplan-<slug>.md` in the workspace (kebab-case), creating `tasks/` if it is missing.

### Coverage

| Item | Covered when the user has given |
|---|---|
| Problem | Who has it today and what it costs them |
| User | A named user or role, and what they do now instead |
| Constraints | Hard limits with numbers: budget, time, stack, compliance |
| Non-goals | At least one thing explicitly left out |
| Success measure | An observable result with a threshold |
| Worst failure | The most likely way this fails, the most costly way it could credibly fail, and what each costs |

### Pre-plan template

```markdown
## Pre-Plan: <idea>

### Verdict
Proceed | Narrow to <smaller scope> | Don't build. One sentence of reasoning taken from the user's answers.

### Brief
Problem, user, hard constraints, non-goals, success measure, the most likely and the most costly failure with their costs. On a Narrow verdict, describe the narrowed scope.

### Open Risks and Unknowns
- Uncovered coverage items and unresolved trade-offs.

### Rejection Criteria
- [ ] Testable check the downstream document must pass.

### Handoff
```

Fill in Handoff by verdict and target:

- **Don't build:** write "None".
- **PRD:** name `requirements-clarifier` as the next skill, with this pre-plan as its input.
- **ARD or deep research:** write a self-contained prompt that the user can paste into a fresh session. It holds the verdict, the scope in effect (the narrowed one on a Narrow verdict), the brief, the open risks and unknowns as questions to investigate, and the rejection criteria.

Keep the pre-plan to one page. It is not the PRD or the ARD.

## Validate

Before saving the pre-plan:

- [ ] The verdict is one of the three values and its reason comes from the user's answers.
- [ ] Every coverage item is in the Brief or under Open Risks and Unknowns, including both failures and their costs.
- [ ] Every rejection criterion can be checked with yes or no, or the section says "Not defined".
- [ ] The Handoff matches the verdict and the target, and a pasted prompt states the scope in effect and every open risk.
- [ ] The pre-plan fits on one page and contains no design.

## Integration

- `requirements-clarifier` turns the pre-plan into user stories and acceptance criteria.
- `create-prd` drafts the PRD after clarification and keeps the rejection criteria in its Document Rejection Criteria section.
- `review-prd` checks the PRD against those criteria.
