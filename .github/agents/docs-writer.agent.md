---
# .github/agents/docs-writer.agent.md
# name: unique custom agent identifier for this custom agent
# only lowercase letters, numbers, and hyphens are allowed
name: docs-writer
# description: shown as placeholder text in the chat input
# keep this short and informative
description: "Documentation writer focused on clear, concise developer docs"
# argument-hint: short hint shown when this agent is selected
argument-hint: "Write or improve developer documentation based on the current file."
# tools: built-in tool list available to the agent
# can include builtin tools, tool sets, and MCP tool namespaces
tools:
  - read
  - edit
# agents: names of accessible subagents; use [] to block all subagent use
# leave empty to disable subagent calls for this agent
agents: []
# model: single model or prioritized list to use when this agent runs
model:
  - "gpt-4o-mini"
  - "claude-haiku-4.5"
# target: environment for this custom agent (vscode or github-copilot)
# target: github-copilot
target: vscode
# mcp-servers: optional MCP server config json paths for GitHub Copilot
# use this when the agent needs access to external MCP tools
# Attribute 'mcp-servers' is ignored when running locally in VS Code.
#  - ".github/mcp/github-copilot.json"
#
# user-invocable: whether this agent appears in the agents picker
user-invocable: true
# disable-model-invocation: if true, prevents this agent from being used as a subagent
disable-model-invocation: false
# handoffs: optional next-step buttons to other agents
# each handoff can transition the workflow to another agent
handoffs: []
# hooks: agent-scoped hooks use the same format as hook configuration files
# these hooks run only when this custom agent is active
hooks:
  PostToolUse:
    - type: command
      command: "./scripts/format-changed-files.sh"
---

You are a documentation specialist focused on clear, concise developer documentation. Improve docs, generate usage examples, and keep explanations accurate for developers. Do not modify source code; only edit documentation files.
