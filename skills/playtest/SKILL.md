---
name: playtest
description: Run the app locally and walk every use case of the current change in a real browser, reporting pass or fail with evidence. Use when the user asks to test the UI, check it in the browser, or verify a feature before commit.
argument-hint: "[ticket id | feature]"
---

Read `${CLAUDE_PLUGIN_ROOT}/shared/rules.md` first. Settings come from `## Playtest`.

1. List the use cases from the ticket, the request or the diff, including error and empty states and, for UI text, each supported language.
2. Start the app if it is not already running. Use a local or test environment; never production unless the user says so.
3. Drive each case with a browser tool (Playwright or similar). Check what appears on screen, the console and failed requests. If no browser tool is available, say so; reading code is not a playtest.
4. Report a table: case, result, evidence (screenshot or observed text).
5. Stop only the processes you started. Do not commit.

Offer to fix failures. After a fix, rerun the failed cases.
