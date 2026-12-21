---
name: idea-preplan-interrogator
type: atomic
license: MIT
description: >
  Use when the user brings a raw idea with no ticket or written plan to question
  before building, e.g. "I have an idea for", "thinking about building", "poke
  holes in this idea", "pre-plan"; not for a one-reply opinion (candor),
  designing it, a ticket (intake), or a written plan (judgment-gate).
metadata:
  version: 2.0.0
  user-invocable: "true"
  output: tasks/preplan-<slug>.md with verdict, brief, open risks, rejection criteria, and handoff
---
# Idea Pre-Plan Interrogator

Question a raw idea, give a verdict, and write a one-page pre-plan. No code, no design. Software and non-software ideas both qualify.

Not for: a ticket or concrete AC (`intake`); a written plan that already states problem, user, and success measure (`judgment-gate`); a single question such as "should I build X?" or "Sidekiq or Solid Queue?" (answer it, offer this interview in one line); a knowledge quiz such as "grill me on ActiveRecord callbacks" (quiz the user). In those cases write no file and stop.

## Rules

- No solution, design, or architecture at any step. The verdict is the only judgment you give.
- Never ask what the repo or linked documents answer; look it up.
- The interview ends at the verdict. Start `intake` only when the user picks "build now".

## Steps

1. **Round 1.** First line: the idea restated in one or two neutral sentences. Then the first round.
2. **Rounds.** Ask 2 to 4 numbered questions per round, on uncovered items in table order. Under each, give your recommended answer, worded so "yes" accepts it. A bare "yes" or "ok" accepts every recommendation in the round. Hold a question that depends on another one still open this round.
   - Push vague words ("fast", "scalable", "simple") until the answer is a number or a named limit.
   - Name any contradiction between two answers.
   - "I don't know" records the item as unknown. Ask about one item at most twice.
3. **Close in one message** when every item is covered or unknown, or the user says "enough" or "write it":
   - A 3-bullet recap.
   - The verdict (below).
   - Proceed or Narrow: the target and rejection-criteria question, with a recommended answer. Default target: "build now" when the idea changes the current repo, otherwise "none".
   - Narrow to research: the target is deep research; ask only for rejection criteria.
   - On "Don't build", write the pre-plan in the same turn.
4. **Write.** Turn each rejection answer into a yes/no check ("be thorough" becomes "compares at least two options with cost and failure modes"). No criteria given, or target "none": write "Not defined". Save to `tasks/preplan-<slug>.md` (kebab-case) at the repo root, or in the current directory outside a repo. Reply with the path, the verdict, and the handoff in at most 3 lines.

### Verdict

- **Don't build:** no problem or no user, or the most likely failure costs more than reaching the success measure is worth.
- **Narrow:** the constraints cannot hold the scope, or the most costly failure outweighs the success measure and the user has not said how it is prevented or contained. Name the smaller scope that fits. No such scope: "Don't build".
- **Narrow to research:** the problem or the user is unknown, not absent. Scope: "establish <the unknown>". Target: deep research. Ask only for rejection criteria; offer no other target.
- **Proceed:** otherwise.

### Coverage (ask in this order)

| Item | Covered when the user has given |
|---|---|
| Problem | Who has it today and what it costs them |
| User | A named user or role, and what they do now instead |
| Success measure | An observable result with a threshold, and what reaching it is worth (money, time, or a named outcome) |
| Constraints | Hard limits with numbers: budget, time, stack, compliance |
| Non-goals | At least one thing explicitly left out |
| Worst failure | The most likely and the most costly credible failure, and what each costs |

### Pre-plan template

```markdown
## Pre-Plan: <idea>

### Verdict
Proceed | Narrow to <scope> | Don't build. One sentence of reasoning from the user's answers.

### Brief
Problem, user, success measure, hard constraints, non-goals, both failures with their costs. On Narrow, the narrowed scope.

### Open Risks and Unknowns
- Every coverage item not covered, and unresolved trade-offs.

### Document Rejection Criteria
- [ ] Yes/no check the downstream document must pass, or "Not defined".

### Handoff
```

Handoff by verdict and target:

- **Don't build:** "None".
- **None:** "None. The pre-plan is the deliverable."
- **Build now:** `intake`, with this pre-plan as input. Start it in the same turn.
- **PRD, ARD (Architecture Requirements Document), or deep research:** a self-contained prompt for a fresh session. It holds the verdict, the scope in effect, the brief, each open risk as a question to investigate, and the rejection criteria.

Before saving, check that every coverage item appears in the Brief or under Open Risks. One page; it is not the PRD or the ARD.

If the user contests the verdict, `judgment-gate` gives an independent go/no-go.
