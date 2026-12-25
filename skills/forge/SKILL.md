---
name: forge
description: Turn a feature into a Claude Design prompt, then grill and build from the design folder the user brings back. Use when the user wants to design a screen or UI with Claude Design, or hands over a returned design folder.
argument-hint: "<feature> | <path to design folder>"
---

Read `${CLAUDE_PLUGIN_ROOT}/shared/rules.md` first.

## No design folder yet
Read the ticket and the existing UI, then print one prompt in a code block for the user to paste into Claude Design: purpose and users, screens and states (empty, loading, error), the project's colors, fonts, components and languages, and what is out of scope. Then stop and ask for the folder.

## Design folder given
1. Read the files. Do not run or install anything from the folder.
2. Compare the design with the codebase: what can be reused, what is missing, what contradicts existing behaviour.
3. Grill the user on those gaps.
4. Build with the project's own components and tokens, not by pasting the exported markup.
5. Offer `/bonfire:playtest`.
