#!/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILLS_SRC="$SCRIPT_DIR/skills"

# Default: install to project-level .claude/skills (current directory)
# Use --global to install to ~/.claude/skills instead
INSTALL_DIR=".claude/skills"
if [[ "${1:-}" == "--global" ]]; then
    INSTALL_DIR="$HOME/.claude/skills"
fi

echo "Installing Discovery-to-Demo skills pipeline to: $INSTALL_DIR"
echo ""

SKILLS=(
    "discovery-to-demo-connector"
    "schema-blueprint-cloud-native"
    "salesforce-oneshot-demo-builder"
    "lwc-suggestion-v2"
    "oneshot-lwc-iteration-v2"
    "demo-talk-track"
    "build-log-generator"
)

mkdir -p "$INSTALL_DIR"

for skill in "${SKILLS[@]}"; do
    if [[ -d "$INSTALL_DIR/$skill" ]]; then
        echo "  [skip] $skill (already exists — delete first to reinstall)"
    else
        cp -R "$SKILLS_SRC/$skill" "$INSTALL_DIR/$skill"
        echo "  [done] $skill"
    fi
done

echo ""
echo "Installed ${#SKILLS[@]} skills."
echo ""
echo "Prerequisites:"
echo "  - Claude Code with MCP servers: Gmail, Google Workspace, Slack, Salesforce DX"
echo "  - A connected scratch org (sf org list to verify)"
echo ""
echo "Quick start:"
echo "  \"Prep me for the [Account] demo\"   → triggers discovery-to-demo-connector"
echo "  \"Build the schema blueprint\"        → triggers schema-blueprint-cloud-native"
echo "  \"Build the demo org\"                → triggers salesforce-oneshot-demo-builder"
echo "  \"Suggest LWC components\"            → triggers lwc-suggestion-v2"
echo "  \"Build [component name]\"            → triggers oneshot-lwc-iteration-v2"
echo "  \"Write the talk track\"              → triggers demo-talk-track"
echo "  \"Generate the build log\"            → triggers build-log-generator"
