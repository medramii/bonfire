---
name: quest
description: Answer "what now" or "what next" from the current conversation, and work with tickets in Jira, Trello, GitHub or a local quest log - grill one, write back decisions and points, create, or move after a merge. Use when the user asks what to do now or next, or about a ticket, card, issue, quest, sprint or board. Never write on your own initiative.
argument-hint: "[ticket id or link | new <title> | sync]"
---

Read `${CLAUDE_PLUGIN_ROOT}/shared/rules.md` first.

Trackers: Jira through the Atlassian tools, Trello through the Trello tools, GitHub through `gh`, or the local quest log. If a linked tracker cannot be reached, say so and stop; do not guess ticket content.

## No argument, "what now", "what next"
Works with or without a tracker, and with an empty backlog. Do not ask to set one up here, and write nothing.

1. Read the latest messages: what was just done, and what was left unchecked, promised, deferred or unanswered.
2. Add open work from git, plus open quests or tickets if a tracker is set up.
3. Offer 2 to 4 concrete next actions as a question, recommended first, each with one line of why. Finishing the current thread comes before new ideas. With no chat history and no backlog, say so and base them on the repository.

## No tracker yet
For a ticket id, `new` or `sync`: if the config names no tracker, look for one (rules.md, Config), then ask: link what you found, or use the local quest log. Save the answer as `type` under `## Tracker`.

## Local quest log
`.bonfire/quests.md`, committed with the repository. Create it on the first write. One entry per quest:

```markdown
## Q1: <title>
status: open | doing | done
points: <number>

<description, decisions, acceptance criteria>
```

Never renumber or delete an entry. The file may reach teammates or the public, so it holds no secrets.

## A ticket id or link
1. Read the ticket with its comments and links, then the code it touches.
2. Grill the user on the open decisions. Write no code until they are settled.
3. Show the text to add (decisions, acceptance criteria, estimate in story points where the tracker has them). Write it after a yes. Add to the ticket; do not erase what others wrote.

## new
Search for a duplicate first. Show title, description and destination (`new-tickets` setting), then create after a yes. For leftovers from a session, list them all and let the user pick.

## sync
Compare merged PRs and local work with ticket states. Show a table of ticket, current state, proposed state and evidence. Move only what the user approves, using the tracker's own states.

A write the user already spelled out ("move ABC-12 to Done") needs no second yes.
