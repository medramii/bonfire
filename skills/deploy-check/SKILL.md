---
name: deploy-check
description: Deploy to a configured environment, then verify health and logs. Use only when the user clearly asks to deploy, or to check that a deployment works. Never on your own initiative.
argument-hint: "[environment] [check]"
---

Read `${CLAUDE_PLUGIN_ROOT}/shared/rules.md` first. Settings come from the `## Deploy: <environment>` section.

1. Know the environment. If the user did not name it, ask.
2. "check" or "is it up": skip to step 4.
3. Show what will ship (revision and commits since the last deploy, if known) and the trigger. Get a yes; always for production, even if asked before. Then trigger and wait for it to finish.
4. Verify: the health check, that the running revision is the expected one when the app exposes it, and the logs since the deploy.
5. Report healthy or not, with the output that shows it. A successful trigger alone is not a successful deploy.

On failure, show the error and offer a fix or a rollback. Do not roll back or redeploy without a yes. Never print secrets found in logs.
