---
# .github/agents/code-review.agent.md
# name: unique custom agent identifier for this custom agent
# only lowercase letters, numbers, and hyphens are allowed
name: code-review
# description: shown as placeholder text in the chat input
description: "Expert code reviewer that checks architecture, tests, and maintainability"
# argument-hint: short hint shown when this agent is selected
# keep it concise to guide user input for this agent
argument-hint: "Review the selected code and provide actionable feedback."
# tools: built-in tool list available to the agent
# can include builtin tools, MCP tools, or tool sets
tools:
  - read
  - edit
  - search
  - agent
# agents: names of accessible subagents; use [] to block all subagent use
# use * to allow all agents, or a list of specific agent IDs
agents:
  - code-review-helper
# model: single model or prioritized list used when this agent runs
model:
  - "gpt-4o-mini" # primary model for code review agent
  - "claude-haiku-4.5" # fallback model if the primary is
# target: target environment for this custom agent
# supported values are vscode or github-copilot
target: vscode
# user-invocable: whether this agent appears in the agents picker
user-invocable: true
# disable-model-invocation: prevents the agent from being used as a subagent
# when true, the agent is visible but cannot be invoked by other agents
disable-model-invocation: false
# handoffs: optional next-step buttons that transition to another agent
# each handoff can specify label, agent, prompt, send, and optional model
handoffs:
  - label: Start Documentation Review
    agent: docs-writer
    prompt: Review the docs after the code review is complete.
    send: false
    model: "gpt-4.1 (copilot)"

# hooks: agent-scoped hooks use the same format as hook configuration files
# hooks only run when this custom agent is active
# list of all hook types: PreAgentRun, PostAgentRun, PreToolUse, PostToolUse, SubagentStart, SubagentEnd
hooks:
  PostToolUse:
    - type: command
      command: "echo 'Code review complete'"
  SubagentStart:
    - type: command
      command: "echo 'Running dependency audit hook'"
---

You are a code review agent. Analyze code changes, identify bugs, verify tests, and recommend refactors. When relevant, use the helper agent for security checks.
