#!/usr/bin/env bash
# generate-release-notes.sh
# This helper script is referenced by the release-notes skill.
# It is a supporting script file, separate from the skill definition.

set -euo pipefail
version="$1"

# This script shows how a skill can use a local helper.
# The skill metadata can point to script, reference, and asset files.

git log --oneline "$(git describe --tags --abbrev=0)..HEAD" > /tmp/release-commits.txt
python3 - <<'PY'
import re
from pathlib import Path
commits = Path('/tmp/release-commits.txt').read_text().splitlines()
groups = {'feat': [], 'fix': [], 'chore': [], 'docs': [], 'other': []}
for line in commits:
    _, msg = line.split(' ', 1)
    m = re.match(r'(feat|fix|chore|docs)(?:\(.+\))?:\s*(.+)', msg, re.IGNORECASE)
    if m:
        groups[m.group(1).lower()].append(m.group(2).strip())
    else:
        groups['other'].append(msg.strip())

output = [f"# Release {version}\n"]
for section in ['feat', 'fix', 'docs', 'chore', 'other']:
    if groups[section]:
        title = {'feat':'Features','fix':'Fixes','docs':'Docs','chore':'Chores','other':'Other'}[section]
        output.append(f"## {title}\n")
        output.extend([f"- {item}" for item in groups[section]])
        output.append('')

Path('CHANGELOG.md').write_text('\n'.join(output))
PY

echo "Generated CHANGELOG.md for version $version"
