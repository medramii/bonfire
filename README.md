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

Settings live in `.bonfire/config.md`, created by asking you once. See [shared/rules.md](shared/rules.md).

`quest` and `forge` need a `grilling` skill, such as the one in [mattpocock/skills](https://github.com/mattpocock/skills). Trackers need their MCP server (Jira, Trello) or `gh` (GitHub).

## Safety

The limits in these skills, such as asking before a deploy or before running a command from a repo's config, are instructions to Claude. No code enforces them, so keep your permission settings as your real guard.

MIT licensed.
