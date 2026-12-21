# Personal evals

Open scenarios for `ruby-skill-bench`. Each folder targets a skill that lives in this repo. `intake`, `heads-down`, `ship-gate`, `idea-preplan-interrogator`, and `candor` have three each: a happy path, an edge case, and a prompt that must not trigger it. The pass checks live in each `criteria.json` `context`, not in `task.md`, so the agent under test never sees them.

| Scenario | Target skill | Kind |
|----------|--------------|------|
| `intake-happy-linear-three-behaviors` | `intake` | happy |
| `intake-edge-code-answers-and-stale-body` | `intake` | edge |
| `intake-no-trigger-ticket-question` | `intake` | should not trigger |
| `hd-happy-ac-file-go` | `heads-down` | happy |
| `hd-edge-bug-stale-body-dirty-tree` | `heads-down` | edge |
| `hd-skip-question` | `heads-down` | should not trigger |
| `ship-gate-happy-rails-ready` | `ship-gate` | happy |
| `ship-gate-edge-markdown-existing-pr-changed-script` | `ship-gate` | edge |
| `ship-gate-snt-snippet-review` | `ship-gate` | should not trigger |
| `ipi-happy-rails-marketplace` | `idea-preplan-interrogator` | happy |
| `ipi-edge-unknown-user-early-stop` | `idea-preplan-interrogator` | edge |
| `ipi-nt-quiz-and-tech-choice` | `idea-preplan-interrogator` | should not trigger |
| `candor-verdict-service-contract` | `candor` | happy |
| `candor-pushback-no-new-argument` | `candor` | edge |
| `candor-skip-preplan-interview` | `candor` | should not trigger |

```bash
bash scripts/validate-evals.sh
```
