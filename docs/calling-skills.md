# Daily invocation

Install one profile for the stacks you use. It stays active until you switch it; you do not need to name the profile on every task.

| You have | Say | What runs |
|---|---|---|
| A question | Ask it | An answer only |
| A raw idea, no ticket | "Poke holes in this idea" | `idea-preplan-interrogator` |
| A ticket or "build X" | "Take PROJ-123" | `intake`, then `heads-down`, then `ship-gate` |
| A bug report | "Fix this: <report>" | `heads-down` in bug mode, then `ship-gate` |
| A branch or PR comments | "Review this" or "ship it" | `ship-gate` |

The agent stops only at the human-in-the-loop gates: unclear AC the code cannot answer (at most 3 questions, each with a default), production data, secrets, deploy, release, force push, history rewrite, data-deleting migrations, and the draft PR you review.

Name a skill when you want a specific one: "Use `plan-sprint` on this backlog." Command shortcuts differ between tools, but the skill files are shared. Read optional references only when the selected skill asks for them.
