---
name: rest
description: Save the current session as a handoff file plus a ready-to-paste prompt for the next session. Use when the user wants to hand off, save progress, wrap up the session, or continue later or in a new session.
argument-hint: "[what the next session should focus on]"
---

Read `${CLAUDE_PLUGIN_ROOT}/shared/rules.md` first.

1. Collect real state now: branch, uncommitted changes, unpushed commits, open PRs and their CI. Do not rely on memory of the conversation.
2. Read the existing `.bonfire/handoff.md`. Carry over items that are still open.
3. Make sure `.bonfire/.gitignore` contains `handoff.md`, then write `.bonfire/handoff.md`:
   - **Goal** of the work
   - **Done**, with how it was verified
   - **Open**, in priority order, the first being the next action
   - **Decisions** and why
   - **Watch out**: failed attempts, traps, things still running
   - **Skills** the next session should use

   Link to tickets, PRs, plans and commits instead of copying them. No keys, passwords or personal data.
4. Print the next-session prompt in a code block: `/bonfire:respawn` followed by one or two lines naming the focus.

If the user gave a focus, shape the handoff around it.
