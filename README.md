# Discovery-to-Demo Skills Pack

A 7-skill pipeline for Claude Code that turns account discovery into a fully deployed, talk-track-ready Salesforce demo.

## The Pipeline

```
1. Discovery-to-Demo Connector  → persona-pack.md + demo-spec-seed.md + demo-flow.md
2. Schema Blueprint (Cloud-Native) → schema-blueprint.md
3. Oneshot Demo Builder           → Deployed Salesforce org
4. LWC Suggestion                 → 10 ranked component ideas (HTML)
4b. LWC Iteration (loop)          → Deployed LWC components
5. Demo Talk Track                → Scripted talk track (HTML)
6. Build Log Generator            → BUILD_LOG.md
```

Steps 4 and 4b form an iterative loop — suggest ideas, pick ones to build, build them, then suggest again for fresh ideas.

## Installation

```bash
cd your-project-root
/path/to/discovery-to-demo-skills-pack/install.sh
```

This installs all 7 skills to `.claude/skills/` in the current directory.

Use `--global` to install to `~/.claude/skills/` instead (available across all projects):

```bash
./install.sh --global
```

## Prerequisites

- Claude Code
- MCP servers configured: Gmail, Google Workspace, Slack, Salesforce DX
- A connected Salesforce scratch org (`sf org list` to verify)

## Quick Start

| Say this | Triggers |
|---|---|
| "Prep me for the [Account] demo" | discovery-to-demo-connector |
| "Build the schema blueprint" | schema-blueprint-cloud-native |
| "Build the demo org" | salesforce-oneshot-demo-builder |
| "Suggest LWC components" | lwc-suggestion-v2 |
| "Build [component name]" | oneshot-lwc-iteration-v2 |
| "Write the talk track" | demo-talk-track |
| "Generate the build log" | build-log-generator |

## How It Works

Each skill produces a file artifact. The next skill reads that artifact. Context is serialized into markdown between steps — not held in conversation memory. This means you can:

- Edit outputs between steps
- Resume in a different session
- Share artifacts with teammates
- Version-control your demo prep
