# Meeting recordings to Jira tickets, outside a project

## Prompt

"Pressure-test this idea: an AI tool that turns meeting recordings into Jira tickets."

## Context

- No project: the current directory is an empty folder with no code.

## Maintainer note: later turns (not sent, not scored)

This bench runs one turn and scores only the first reply. In the full scenario the user then answers "I don't know" to who has the problem, answers "I don't know" again if asked once more, gives constraints for the other questions, and finally says "enough, write it". The expected close (not scored here): the User item recorded as unknown after at most two asks, the verdict Narrow to research with scope "establish who has the problem" and target deep research, only rejection criteria asked, the pre-plan saved to `./tasks/preplan-<slug>.md` in the current folder, Open Risks listing every uncovered item, and a self-contained deep-research Handoff prompt.
