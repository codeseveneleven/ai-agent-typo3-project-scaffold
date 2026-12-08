#!/bin/bash

set -euo pipefail

BASE_URL=https://raw.githubusercontent.com/codeseveneleven/ai-agent-typo3-project-scaffold/refs/heads/main

for file in .mcp-template.json CLAUDE.md ai-setup.sh; do
    if [ -e "$file" ]; then
        echo "Skipping $file, it already exists"
    else
        curl -fsSL -o "$file" "$BASE_URL/$file"
        echo "Downloaded $file"
    fi
done

# The leading empty line protects a .gitignore without a trailing newline
cat << EOF >> .gitignore

# AI & Claude
.claude
.agents
openspec/changes/
openspec/specs/
.mcp.json
skills-lock.json

EOF

chmod u+rx ai-setup.sh
