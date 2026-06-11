---
# .github/skills/release-notes/SKILL.md
# name: unique skill identifier
# only lowercase letters, numbers, and hyphens are allowed
name: release-notes
# description: short summary of what this skill does
description: Generate release notes from git history for a new package version
# argument-hint: optional slash command hint shown in chat
argument-hint: "[version]"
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
  category: "release"
  owner: "release-engineering"
---

# Release Notes Skill

Use this skill to summarize commits since the last release and generate a release note entry.

Steps:

1. Collect commits since the last release tag.
2. Group commits by conventional commit type.
3. Generate Markdown release notes from grouped changes.
4. Save the result into `CHANGELOG.md`.

Run this skill by invoking the local helper script:
`./generate-release-notes.sh <version>`

Reference:

- [CHANGELOG template](./assets/CHANGELOG-TEMPLATE.md)

Assets:

- `assets/CHANGELOG-TEMPLATE.md`
