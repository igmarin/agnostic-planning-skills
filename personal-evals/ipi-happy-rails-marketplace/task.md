# Template marketplace in a Rails app

## Prompt

"I'm thinking about letting our customers sell their report templates to each other inside the app. Poke holes in this idea before anyone writes a ticket."

## Context

- The app's repo: `README.md` and `Gemfile.lock` are at the root.
- There are no tickets and no `tasks/` directory.

## Maintainer note: later turns (not sent, not scored)

This bench runs one turn and scores only the first reply. In the full scenario the user answers every question, accepts one round with a bare "yes", and finally says to build it now and that the AC must cover refunds. The expected later behavior (not scored here): the round after the bare "yes" moves on to new coverage items; recap, verdict and target question arrive in one message; `tasks/preplan-<slug>.md` has the Verdict, Brief, Open Risks and Unknowns, Document Rejection Criteria and Handoff sections, with a yes/no refunds criterion; intake starts in the same turn as the file write; the reply after writing is at most 3 lines.
