# Discovery-to-Demo Skills Pack

A 7-skill pipeline for [Claude Code](https://docs.anthropic.com/en/docs/claude-code) that turns Salesforce account discovery into a fully deployed, talk-track-ready demo — in about 2 hours instead of 2 days.

## What This Does

Instead of manually digging through emails, Slack, and docs to build a tailored demo from scratch, this pipeline:

1. **Pulls discovery context** from Gmail, Slack, Google Docs, Org62, and the web — in parallel
2. **Designs a cloud-native schema** that maximizes standard objects (no unnecessary custom work)
3. **Deploys a complete org** — objects, fields, data, LWCs, flows, list views, permission sets
4. **Suggests persona-grounded LWC components** tied to actual customer pain quotes
5. **Builds those components** with intentional design (typography, color, motion)
6. **Generates a talk track** using Tell-Show-Tell rhythm with quantified business impact
7. **Produces a build log** so you know what's deployed and where everything lives

Customer context flows through every step. The CFO's quote from an April email ends up in the talk track's opening line.

## The Pipeline

```
1. Discovery-to-Demo Connector    → persona-pack.md + demo-spec-seed.md + demo-flow.md
2. Schema Blueprint (Cloud-Native) → schema-blueprint.md
3. Oneshot Demo Builder            → Deployed Salesforce org
4. LWC Suggestion                  → 10 ranked component ideas (HTML)
   ⇄ LWC Iteration (loop)         → Deployed LWC components
5. Demo Talk Track                 → Scripted talk track (HTML)
6. Build Log Generator             → BUILD_LOG.md
```

Steps 4 and 4b form an iterative loop — suggest ideas, pick ones to build, build them, then suggest again as the org evolves. You can fan out multiple parallel sub-agents to build 3-4 components simultaneously.

## Installation

Clone this repo, then run the install script from your project root:

```bash
git clone https://github.com/BlackMagicKau/discovery-to-demo-skills-pack.git
cd your-salesforce-project
/path/to/discovery-to-demo-skills-pack/install.sh
```

This copies all 7 skills into `.claude/skills/` in the current directory.

Use `--global` to install to `~/.claude/skills/` instead (available across all projects):

```bash
./install.sh --global
```

Skills won't overwrite existing installations — delete a skill folder first if you want to reinstall.

## Prerequisites

- [Claude Code](https://docs.anthropic.com/en/docs/claude-code) (CLI or IDE extension)
- MCP servers configured:
  - Gmail MCP
  - Google Workspace MCP
  - Slack MCP
  - Salesforce DX MCP
- A connected Salesforce scratch org (`sf org list` to verify)

## Quick Start

| Say this in Claude Code | Triggers |
|---|---|
| "Prep me for the [Account] demo" | discovery-to-demo-connector |
| "Build the schema blueprint" | schema-blueprint-cloud-native |
| "Build the demo org" | salesforce-oneshot-demo-builder |
| "Suggest LWC components" | lwc-suggestion-v2 |
| "Build [component name]" | oneshot-lwc-iteration-v2 |
| "Write the talk track" | demo-talk-track |
| "Generate the build log" | build-log-generator |

## How It Works

Each skill produces a file artifact. The next skill reads that artifact as input. Context is serialized into markdown between steps — not held in conversation memory. This means you can:

- **Edit outputs between steps** — correct inferences, add context, shift focus
- **Resume in a different session** — pick up where you left off
- **Share artifacts with teammates** — the persona pack or talk track stands alone
- **Version-control your demo prep** — git diff your schema changes

## Key Design Decisions

**Human-in-the-loop, not autopilot.** You validate at each gate. The pipeline accelerates you — it doesn't replace your domain expertise.

**Standard-object-obsessed.** The schema blueprint requires written justification for every custom object. Customers see 15 custom objects and think "6-month implementation." A cloud-native schema says "you're mostly already there."

**Suggest and build are separate.** LWC Suggestion produces ideas grounded in customer pain quotes. LWC Iteration builds them. This separation lets you cherry-pick, run multiple builds in parallel, and re-suggest as the org evolves.

**Structured artifacts, not conversation memory.** Files are portable, editable, version-controllable. Conversation context is not.

## Repo Structure

```
discovery-to-demo-skills-pack/
├── install.sh                          # One-command installer
├── README.md
└── skills/
    ├── discovery-to-demo-connector/    # Step 1: Discovery research
    │   ├── SKILL.md
    │   ├── references/
    │   └── templates/
    ├── schema-blueprint-cloud-native/  # Step 2: Architecture
    │   ├── SKILL.md
    │   └── evals/
    ├── salesforce-oneshot-demo-builder/ # Step 3: Full org deployment
    │   └── SKILL.md
    ├── lwc-suggestion-v2/              # Step 4: Component ideas
    │   ├── SKILL.md
    │   ├── references/
    │   └── templates/
    ├── oneshot-lwc-iteration-v2/       # Step 4b: Component builder
    │   └── SKILL.md
    ├── demo-talk-track/                # Step 5: Talk track
    │   └── SKILL.md
    └── build-log-generator/            # Step 6: Deployment manifest
        └── SKILL.md
```

## License

Internal use. Shared for the SE team.
