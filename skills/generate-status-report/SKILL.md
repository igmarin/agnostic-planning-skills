---
name: generate-status-report
type: atomic
license: MIT
description: >
  Use when the user asks for a stakeholder status report, sprint or weekly
  update, or a risk register for a plan, and every status and risk must come
  from real evidence.
metadata:
  version: 2.0.0
  user-invocable: "true"
---
# Generating a Status Report

Write an honest status report with a risk section backed by evidence.

## Rules

- Never invent progress. Unknown status is "needs update".
- Never hide blockers or risks. Name an owner for each blocker.
- Every risk cites its evidence: a task, ticket, or requirement. Drop a risk with no evidence.
- Rate risks honestly. Not everything is high.
- Each risk has at least one concrete mitigation and an owner.
- Use active voice.

## Steps

1. Gather task progress, sprint data, and blockers.
2. Sort items into Accomplished, In Progress, Blocked, and Upcoming.
3. Scan the plan for risks (below) and rate each one.
4. Write a 2 to 4 sentence executive summary with a health value.
5. Fill in the template. Check that no status is invented.

## Risk scan

Look for these six patterns:

1. Dependency chain: task B waits on unfinished task A.
2. Single point of failure: one owner for a critical item.
3. Ambiguous requirement: TBD, or vague acceptance criteria.
4. External dependency: a third-party API, vendor, or regulator.
5. Capacity: someone over-allocated, or holidays overlap.
6. Technical uncertainty: new technology, an unproven integration, or no spike.

Rate each risk on Likelihood (High, Medium, Low), Impact (High, Medium, Low), and Proximity (Immediate, Near-term, Future). Give the top 3 a fuller mitigation (prevention, contingency, owner).

When the user asks only for a risk register, return the Risks table with Evidence, Mitigation, and Owner columns, plus counts by severity and proximity.

## Template

```markdown
# Status Report: [Project / Sprint Name]
**Period:** [Start] – [End]   **Prepared:** [Date]   **Author:** [Name]

## Executive Summary
**Health:** On Track | At Risk | Blocked
[2–4 sentences]

## Accomplishments
- [Task / milestone] — [context]

## In Progress
| Task | Owner | Status | ETA |

## Blocked
| Task | Blocker | Owner | Resolution Plan |

## Risks
| # | Risk | Likelihood | Impact | Proximity | Evidence | Mitigation | Owner |

## Next Steps
- [Action] — Owner: [Name], Due: [Date]
```

## Integration

- `plan-sprint` supplies the plan, estimates, and capacity the report tracks.
