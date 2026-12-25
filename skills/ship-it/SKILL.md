---
name: ship-it
description: Commit, push and open a pull request, watch CI, and merge or clean up branches when told. Use only when the user clearly asks to commit, push, open or merge a PR, ship, or "do git". Never on your own initiative.
argument-hint: "[commit | push | pr | merge | cleanup]"
---

Read `${CLAUDE_PLUGIN_ROOT}/shared/rules.md` first.

## How far to go
Stop exactly where the user said. "commit" means commit only. With no instruction, go as far as an open PR with its CI result. Merging and deleting branches each need an explicit word.

## Steps
1. Read `git status` and the diff. Stage only files that belong to this change. Stop and warn on secrets, `.env` files or build output.
2. On the base branch, create a branch first.
3. Commit with the repository's configured identity, following its message style. While `attribution` is `off` (the default), add no `Co-Authored-By` trailer and no "Generated with" line, in commits or PR bodies.
4. Push. Open a PR, or reuse the open one. State in it what changed and how it was tested.
5. Watch CI (`gh pr checks --watch`, or the host's equivalent) and report the result with the failing output. Fix failures only if the fix is part of this change.
6. Conflicts: merge the base branch in, resolve, rerun tests, and say what you kept.
7. Merge only when told and CI is green. Cleanup only when told: delete only branches whose work is merged, and list them.

Never force-push or rewrite pushed history without asking. No remote or no `gh`: do what is possible and say what was skipped.
