# Daily invocation

Install one profile for the stacks you use. It stays active until you switch it; you do not need to name the profile on every task.

| You have | Say | What runs |
|---|---|---|
| A question | Ask it | An answer only |
| A raw idea, no ticket | "Poke holes in this idea" | `idea-preplan-interrogator` |
| A ticket or "build X" | "Take PROJ-123" | `intake`, then `heads-down`, then `ship-gate` |
| A bug report | "Fix this: <report>" | `heads-down` in bug mode, then `ship-gate` |
| A branch or PR comments | "Review this" or "ship it" | `ship-gate` |

The agent stops only at the human-in-the-loop gates: production data, secrets, deploy, release, force push, history rewrite, data-deleting migrations, and the draft PR you review. It also stops when it cannot go on: an unreadable ticket, a ticket that needs invented behavior, the same error after 3 different fixes, a second CI failure, more than one PR body draft and no way to tell which, or a ready (non-draft) PR you did not ask it to update. Unclear AC are not a stop: `intake` asks at most 3 questions, each with the default it takes, and keeps going.

Name a skill when you want a specific one: "Use `plan-sprint` on this backlog." Command shortcuts differ between tools, but the skill files are shared. Read optional references only when the selected skill asks for them.
