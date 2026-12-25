---
name: respawn
description: Pick up where the last session stopped. Reads the handoff, checks git, PRs, CI and the tracker, and offers next actions. Use when the user says continue, resume, where did we leave off, or what is left from last time.
argument-hint: "[focus]"
---

Read `${CLAUDE_PLUGIN_ROOT}/shared/rules.md` first. This command only reads; change nothing until the user picks an action.

1. Read `.bonfire/handoff.md` if it exists. Otherwise say there is none and work from the repository.
2. Check the real state: branch, uncommitted changes, unpushed commits, recent log, open PRs and CI, open tickets from the configured tracker. Skip what is not set up and say so in one line.
3. Where the handoff disagrees with reality, reality wins. Point out each difference.
4. Report briefly: where things stand, then what is open.
5. Offer 2 to 4 next actions as a question, the most useful one first.
