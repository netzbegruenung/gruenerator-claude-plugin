#!/usr/bin/env bash
# Builds the upload ZIP for the OpenAI plugin directory.
# Manifests come from the `openai` branch, skills and licence from `main` (the Claude plugin).
set -euo pipefail

root="$(git rev-parse --show-toplevel)"
out="$(cd "$(dirname "${1:-gruenerator-openai.zip}")" && pwd)/$(basename "${1:-gruenerator-openai.zip}")"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

git -C "$root" fetch -q origin main openai
git -C "$root" archive origin/openai plugin.json mcp.json assets | tar -x -C "$tmp"
git -C "$root" archive origin/main skills LICENSE | tar -x -C "$tmp"

rm -f "$out"
(cd "$tmp" && zip -qr "$out" plugin.json mcp.json skills assets LICENSE)
echo "$out"
