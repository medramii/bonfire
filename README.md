# bonfire

A Claude Code plugin for the loop between sessions: rest, respawn, ship.

```
claude plugin marketplace add medramii/bonfire
claude plugin install bonfire@bonfire
```

| Command | What it does |
|---|---|
| `/bonfire:rest` | Save a handoff and the next-session prompt |
| `/bonfire:respawn` | Resume, check real state, offer what's next |
| `/bonfire:ship-it` | Commit, push, PR, CI; merge only when told |
| `/bonfire:quest` | "What now?", and tickets in Jira, Trello, GitHub or a local log |
| `/bonfire:deploy-check` | Deploy, then verify health and logs |
| `/bonfire:playtest` | Walk use cases in a local browser |
| `/bonfire:forge` | Claude Design prompt, then build from the result |
| `/bonfire:compass` | Turn task routing on or off |

Settings live in `.bonfire/config.md`, created by asking you once. See [shared/rules.md](shared/rules.md).

`quest` and `forge` need a `grilling` skill, such as the one in [mattpocock/skills](https://github.com/mattpocock/skills). Trackers need their MCP server (Jira, Trello) or `gh` (GitHub).

## Routing

Off until you run `/bonfire:compass on`, for all your work or for one repository. Then each session sizes a task before starting it: Small is built directly, Normal is grilled first, Big gets a written spec. The build ends with a reviewed diff and nothing committed.

## Works well with

None of these is required to route; a missing one means Claude does that step itself. `compass` offers to install them the first time.

- [superpowers](https://github.com/obra/superpowers): plans and verification
- [ponytail](https://github.com/DietrichGebert/ponytail): small code and review
- [mattpocock/skills](https://github.com/mattpocock/skills): grilling
- [Elephant-Goldfish](https://github.com/google/elephant-goldfish-model): large designs
- Playwright (official plugin): `playtest`

## Safety

The limits in these skills, such as asking before a deploy or before running a command from a repo's config, are instructions to Claude. No code enforces them, so keep your permission settings as your real guard.

MIT licensed.
