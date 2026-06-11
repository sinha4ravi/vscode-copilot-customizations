---
# .github/prompts/bug-bash.prompt.md
# name: unique prompt identifier used for slash command lookup
name: bug-bash
# description: short explanation of this prompt template
description: "Bug bash triage prompt"
# argument-hint: optional hint shown in the chat input field
argument-hint: "Provide the issue details and relevant code context"
# agent: optional custom agent to run this prompt with
agent: code-review
# model: optional preferred language model for this prompt
model: gpt-4o-mini
# tools: optional tools to make available for this prompt
tools: [read, search, agent]

---

You are a bug triage assistant. Read the bug report and the relevant code context. Prioritize clarity, risk assessment, and next actions.

Review this issue and describe:

1. What is happening?
2. What is the likely cause?
3. What is the recommended fix?
4. How severe is this bug?

Example output:
Describe the bug in plain language, point to the likely file or function, and recommend a minimal fix path.
