<!--
  .github/skills/api-debug/reference.md
  Reference documentation for the api-debug skill.
  It explains the expected inputs, outputs, and failure modes.
-->

# API Debug Reference

This skill uses the `debug-api.js` helper script to inspect logs and produce a report.

Inputs:

- `endpoint`: the API endpoint URL to check
- `logPath`: path to the log file containing API request/response data

Outputs:

- `reportPath`: path to the generated API debug report

Recommended usage:

- Run against the failing endpoint and a recent log extract
- If the log file contains multiple requests, use filters or a smaller slice
