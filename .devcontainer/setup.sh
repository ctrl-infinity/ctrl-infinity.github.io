#!/usr/bin/env bash
set -euo pipefail

# Mounted volumes are created root-owned on first container start;
# fix ownership so the non-root "node" user can persist auth.
sudo chown -R node:node /home/node/.claude
sudo chown -R node:node /home/node/.gemini

sudo apt-get update

npm install

# Antigravity CLI (agy) — Google's agentic coding CLI, the successor to Gemini CLI.
# The installer always fetches the latest release.
curl -fsSL https://antigravity.google/cli/install.sh | bash

# Agent skills, installed at user level for Claude Code and Antigravity.
# A new codespace starts with empty ~/.claude and ~/.gemini volumes, so they
# have to be installed here. A failed download should not fail the whole setup.
npx -y impeccable@4 install --yes --scope=global --providers=claude,antigravity </dev/null \
  || echo "WARNING: impeccable skill install failed; re-run: bash .devcontainer/setup.sh" >&2
