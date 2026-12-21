---
name: plan-sprint
type: atomic
license: MIT
description: >
  Use when the user asks to rank a backlog (RICE, MoSCoW, value vs effort,
  WSJF), pick tickets for a sprint, set a sprint goal, or check capacity.
metadata:
  version: 2.0.0
  user-invocable: "true"
---
# Planning a Sprint

Rank the backlog, then select tickets, set one goal, and commit to a scope the team can finish. A request only to rank ends at the ranked list: no selection, goal, dates or velocity.

## Rules

- Force a relative order. Not everything is high priority, and every rank has a stated reason.
- Score an item only when you understand its impact and effort. Flag the rest for clarification instead of guessing.
- Plan to at most 80% of capacity, and never above historical velocity.
- Do not select tickets with unresolved dependencies, unclear acceptance criteria, or no estimate.
- One sprint goal. Every selected ticket supports it.

## Rank the backlog

Use the framework the team already uses; otherwise pick one and say why.

| Framework | Score |
|---|---|
| RICE | Reach (users per quarter) × Impact (0.25 to 3) × Confidence (50/80/100%) ÷ Effort (person-weeks) |
| MoSCoW | Must, Should, Could, Won't |
| Value vs effort | 2×2 matrix; high value and low effort first |
| WSJF | (User value + Time criticality + Risk reduction) ÷ Job size, each 1 to 10 |

Break ties by dependencies, then by strategic fit. Output: `| Rank | Item | Score | Reason |`, plus the per-item dimensions for scored frameworks.

When tickets lack estimates, size them on one stated scale (Fibonacci points, t-shirt sizes, or time ranges) with a confidence per ticket. Never default to "3 points" or "Medium". Never mix scales in one table; if the scale changes, re-estimate the whole table. Split anything at 13 points, XL, or over two weeks. Recommend a spike for a low-confidence ticket.

## Plan the sprint

1. **Inputs:** the ranked backlog, team size, sprint dates, and velocity for the last 3 to 5 sprints.
2. **Goal:** one sentence.
3. **Select** from the top of the ranked backlog until the total reaches 80% of capacity.
4. **Check** each selected ticket against the rules above and the anti-patterns below.
5. **Flag** tickets that almost made it, dependency risks, and stretch goals.

### Capacity

- Theoretical capacity: `team_size × sprint_days × 6h × utilisation`. Utilisation is 0.8 for a stable team, 0.6 to 0.7 for a new or uncertain one.
- Velocity: mean of the last 3 to 5 sprints, excluding disrupted ones. No history: `theoretical_capacity × 0.6`. Declining trend: use the latest sprint.
- Totals need an additive unit: the unit of the cap (points with velocity history, hours without). T-shirt sizes do not add up; convert them first with a stated mapping (for example S = 2, M = 5, L = 8 points). Use the team's mapping; with none, state the one you assume from past sprints, or ask once if there is no history. Never total unconverted labels.

### Anti-patterns

| Anti-pattern | Fix |
|---|---|
| Planning to 100% capacity | Cap at 80% |
| Unestimated tickets | Estimate before committing |
| Several sprint goals | One goal |
| Ignored dependencies | Resolve or defer the dependent ticket |
| Carry-over without re-estimation | Re-estimate carry-over |

## Output

1. Header: name, dates, duration, team capacity.
2. Sprint goal.
3. Selected tickets: `| Rank | Ticket | Estimate | Confidence | Notes |`
4. Capacity: total committed, buffer (%), stretch goals.
5. Deferred: the top 3 items that did not fit.

Worked example: [assets/example-sprint-plan.md](assets/example-sprint-plan.md).

## Integration

| Skill | When |
|---|---|
| `generate-status-report` | Report progress and risks against the sprint plan |
| `judgment-gate` | Get an independent judgment on a contested ranking |
| `github-issue` | Create or move the selected issues, when asked |
