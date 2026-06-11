---
# .github/skills/api-debug/SKILL.md
# name: unique skill identifier
# only lowercase letters, numbers, and hyphens are allowed
name: api-debug
# description: short summary of what this skill does
description: Debug API failures by parsing logs and suggesting fixes.
# argument-hint: optional slash command hint shown in chat
argument-hint: "[endpoint] [logPath]"
# compatibility: optional runtime or platform compatibility string
compatibility: "vscode@1.0.0"
# context: optional loading mode for the skill (inline or fork)
context: inline
# user-invocable: whether this skill appears in the slash command list
user-invocable: true
# disable-model-invocation: if true, prevents the skill from loading automatically
disable-model-invocation: false
# license: SPDX identifier for the skill's license
license: "MIT"
# metadata: arbitrary key/value metadata for search or automation
metadata:
  category: "debug"
  owner: "platform-team"
---

# API Debug Skill

Use this skill to investigate API failures with endpoint metadata and log analysis.

Steps:

1. Run the debugging script against the target endpoint and log file.
2. Parse error patterns from the specified logs.
3. Summarize the likely root cause and recommend next troubleshooting steps.

Run this skill with:
`node debug-api.js --endpoint <endpoint> --log <logPath>`

Reference:

- [Error code guide](./reference.md)

Assets:

- `assets/error-codes.json`
