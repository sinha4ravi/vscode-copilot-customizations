# Medium Agent Customization Plugin Sample

This repository contains a sample VS Code agent customization plugin built from workspace files.

## What is included

- `.github/agents/` — custom agents for code review and documentation workflows
- `.github/skills/` — reusable skills for release notes and API debugging
- `.github/hooks/` — workspace hook configuration examples
- `.github/mcp/` — sample MCP server configuration
- `plugin.json` — plugin manifest that bundles the customization files

## Install the plugin locally in VS Code

### Option 1: Add a local plugin path in VS Code settings

1. Open VS Code.
2. Open your settings file (`settings.json`).
3. Add or update the `chat.pluginLocations` setting with the local workspace path:

```json
"chat.pluginLocations": {
  "/Users/ravianandsinha/Documents/ravi_code/medium": true
}
```

4. Save the settings file.
5. Restart VS Code if the plugin does not appear immediately.

### Option 2: Install from source using a local repository URL

1. Open the Command Palette (`⇧⌘P`).
2. Run `Chat: Install Plugin From Source`.
3. Enter a Git repository URL or a local file URI, for example:

```text
file:///Users/ravianandsinha/Documents/ravi_code/medium
```

4. Confirm the plugin install when prompted.

## Verify the plugin

- Open the Chat view in VS Code.
- Use the Agent Customizations editor to confirm the plugin is loaded.
- Check that the `code-review`, `docs-writer`, and `code-review-helper` agents appear under custom agents.
- Verify that the `release-notes` and `api-debug` skills are available.

## Notes

- The plugin is recognized by VS Code because `plugin.json` is present at the workspace root.
- If a plugin does not appear, ensure the path points to the correct repository root and that `plugin.json` is valid.
