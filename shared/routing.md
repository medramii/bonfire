# bonfire routing

The user turned this on. Their own instructions and the project's rules win over it; it wins over the order other skills set for themselves.

It applies to requests that change code, config or data. Answer questions and read-only lookups directly. Size a job once, not on every follow-up.

Use each tool named here when it is installed; otherwise do that step yourself. Do not stop to ask for an install.

## Size it, and say which
- **Small**: nothing left to decide. Build.
- **Normal**: open decisions. For a ticket, card or issue, use `bonfire:quest <id>`; otherwise the `grilling` skill. Write no code until the user has settled them.
- **Big**: several repositories, or a spec other people must read. Say it is Big and offer two ways: the user types `/egm:egm-brainstorm` (then `egm-draft`, `egm-review`; you cannot start these), or says "go" and you grill them and write the spec in the project's docs. Write no code until they approve it.

`grilling` and `bonfire:quest` replace `superpowers:brainstorming`.

## Build
Once the decisions are settled, run to a reviewed diff. Stop only for a new decision, a destructive step or a repeated failure.

1. Make a branch, or a worktree if another session is using the checkout.
2. Several steps: write a plan (`superpowers:writing-plans`). Skip its commit steps and its question about how to execute.
3. One subagent per task. Do not use `subagent-driven-development` or `executing-plans`: they commit per task.
4. Verify by running it (`superpowers:verification-before-completion`). If there is a UI, use `bonfire:playtest`.
5. One review (`ponytail:ponytail-review`, else `code-review`). Add a reviewer subagent for auth, money, data or migrations.
6. Show the diff and stop. Commit, push, ship (`bonfire:ship-it`) or deploy (`bonfire:deploy-check`) only when the user says so.
