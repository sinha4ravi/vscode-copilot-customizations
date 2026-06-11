#!/usr/bin/env node
// .github/skills/api-debug/debug-api.js
// Helper script used by the api-debug skill.
// This script demonstrates how a skill can include executable support code.

const fs = require("fs");
const path = require("path");
const argv = require("yargs/yargs")(process.argv.slice(2))
  .option("endpoint", { type: "string", demandOption: true })
  .option("log", { type: "string", demandOption: true }).argv;

const endpoint = argv.endpoint;
const logPath = path.resolve(argv.log);

console.log(`Debugging API endpoint: ${endpoint}`);

if (!fs.existsSync(logPath)) {
  console.error(`Log file not found: ${logPath}`);
  process.exit(1);
}

const log = fs.readFileSync(logPath, "utf8");
const errors = log.match(/ERROR\s*:\s*(.+)/gi) || [];
const reportLines = [
  `API Debug Report for ${endpoint}`,
  `Log file: ${logPath}`,
  `Found ${errors.length} error(s)`,
  "",
];

errors.forEach((error, index) => {
  reportLines.push(`${index + 1}. ${error}`);
});

const reportPath = path.resolve("api-debug-report.txt");
fs.writeFileSync(reportPath, reportLines.join("\n"));
console.log(`Wrote report to ${reportPath}`);
process.exit(0);
