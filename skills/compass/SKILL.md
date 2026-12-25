---
name: compass
description: Turn bonfire routing on or off, or show its state. Routing sizes each task as Small, Normal or Big and picks the skills for it. Use when the user asks to enable, disable or check routing. Never change it on your own initiative.
argument-hint: "[on | off] [user | repo]"
---

Read `${CLAUDE_PLUGIN_ROOT}/shared/rules.md` first. The rule itself is `${CLAUDE_PLUGIN_ROOT}/shared/routing.md`.

The setting is one line, `routing: on` or `routing: off`, in `~/.bonfire/config.md` (all of the user's work) or the repository's `.bonfire/config.md`. The repository line wins.

## No argument
Show both lines, the result, and the missing tools from the table below. Change nothing.

## on, off
1. If the user did not say user or repo, ask. A repository config is committed, so it also applies to teammates who use bonfire.
2. Set the line in that file, keeping everything else.
3. Say it applies from the next session or after `/clear`. After `on`, also follow `routing.md` now.

## Suggested tools
The first time routing is turned on (no `tools-offered: yes` in `~/.bonfire/config.md`), show the missing ones with their commands, ask which to install, run only those, then add `tools-offered: yes` to that file. None is required. A tool is present when its skills or MCP tools are available, however it was installed.

| Tool | Used for | Install |
|---|---|---|
| grilling (mattpocock/skills) | settling decisions | `claude plugin marketplace add mattpocock/skills` then `claude plugin install mattpocock-skills@mattpocock` |
| superpowers | plans, verification | `claude plugin install superpowers@claude-plugins-official` |
| ponytail | small code, review | `claude plugin marketplace add DietrichGebert/ponytail` then `claude plugin install ponytail@ponytail` |
| Elephant-Goldfish (egm) | Big designs | `claude plugin marketplace add google/elephant-goldfish-model` then `claude plugin install egm@egm` |
| playwright | `/bonfire:playtest` | `claude plugin install playwright@claude-plugins-official` |
