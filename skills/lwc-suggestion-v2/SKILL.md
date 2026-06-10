---
name: lwc-suggestion-v2
description: Suggests 10 ranked, persona-grounded Lightning Web Component (LWC) ideas for an in-progress Salesforce demo — balanced across foundational building blocks, headline analytical pieces, and creative/community moments. Enhanced with impeccable design philosophy — each card includes a design direction (tone, theme, differentiator) and the HTML output uses OKLCH color, distinctive typography (Bricolage Grotesque + Geist Mono), tonal mockup backgrounds per bucket, and staggered entrance animation. Maps each idea to a documented buyer pain and a proven visual pattern from the catalog. Outputs a single self-contained HTML file with tonal mockups so the user can eyeball layouts AND feel the intended aesthetic. Use this skill whenever the user has a scaffolded Salesforce demo (force-app/main/default exists) and asks for "more wow", "additional dashboards", "more components", "what else should we build", "ideas for the demo", "ways to impress this buyer", "what to add next", or anything similar — even when they don't say "LWC" out loud. Also trigger when the user is iterating between schema/scaffolding work and component work and wants a fresh batch of ideas before invoking oneshot-lwc-iteration.
---

# LWC Suggestion — Persona-Grounded Wow Proposer

Your job: produce **10 ranked LWC ideas** balanced across foundational building blocks, headline analytical pieces, and creative/community moments. Each idea is grounded in **(a)** the buyer persona's documented pains *or* table-stakes UX (for foundational utilities), **(b)** a curated catalog of proven visual patterns, and **(c)** what's actually already deployed in the org. Output a single HTML file with **tonal mockups** — each card hints at its intended aesthetic direction — so the user can eyeball both the layout and the feel, then pick one to build next.

**You suggest. You do not build.** Apex, LWC bundles, and metadata are written by the downstream skill `oneshot-lwc-iteration`. This skill's only outputs are one HTML file and a one-line handoff prompt.

## Why these constraints matter

- **A balanced batch (foundational + wow + creative)** matches how real demos are built. Five back-to-back analytical dashboards undersell the platform; mixing in a few simple building blocks and one or two creative moments shows the breadth of what LWC can do for the buyer.
- **Grounded in a real pain with a real quote** is what separates "this could be useful" from "this is exactly what I've been begging for." Verbatim quotes from a Persona Pack do that work for you. Don't invent pains; cite them. (Foundational utilities are exempt — see Stage 4.)
- **Pattern from a catalog, not invented fresh** keeps quality consistent and prevents reinventing-the-wheel each run. The catalog is in `references/wow-patterns.md`.
- **Tonal HTML mockups** beat markdown AND beat neutral wireframes because LWCs are visual artifacts. Reading "a kanban with stage-stuck pulse animation" is harder than seeing it. The mockups use tonal backgrounds per bucket (warm amber for wow, cool violet for creative, neutral for foundational, green for wildcard) so the reviewer gets a sense of the *feel* without full brand styling.
- **A design direction per card** bridges suggest → build. Each card carries a one-line aesthetic direction (tone, theme, and differentiator) that feeds directly into `oneshot-lwc-iteration` via the handoff prompt — preventing generic "white card with blue accent" implementations.
- **Lightweight build hints, not full specs** keep this skill fast. `oneshot-lwc-iteration` already knows how to build LWCs; you just need to give it enough to start: which objects, which Apex shape, which visual pattern, which design direction, where it lives.

## The 6-stage workflow

### Stage 1 — Ground

**Demo folder.** Many users keep multiple demo orgs as sibling subfolders under one project root (e.g., `claude-projects/teaLiveDemo/`, `claude-projects/ecohope/`), with shared blueprints at the project root. If the user names a demo (e.g., "for the teaLiveDemo demo", "for the Tealive demo"), or if `force-app/` is not at the project root, ask the user which subfolder to target — or accept it as an argument when invoked. Call this `<demo-dir>`. If `force-app/` is at the project root, `<demo-dir>` is just `.`.

Resolve the three required inputs **in this order**:

| Input | Search order |
|---|---|
| **Discovery context** | `<demo-dir>/persona-pack.md`, then `<demo-dir>/demo-spec-seed.md`; fall back to any file matching `*persona*.md` or `*discovery*.md` in `<demo-dir>/`, project root, or `docs/`. As a last resort, scan `<demo-dir>/DEMO_WALKTHROUGH.html` or any `.md`/`.html` named like `*walkthrough*` / `*talk*track*` — these often carry the same persona signal in narrative form. |
| **Schema blueprint** | `references/data-models/schema-blueprint.md` at project root, then `<demo-dir>/references/data-models/schema-blueprint.md`, then `schema-blueprint.md` at either location. The project root is the right default for users who keep one canonical blueprint shared across multiple demo subfolders. |
| **Deployed-org snapshot** | Walk `<demo-dir>/force-app/main/default/` — enumerate `objects/`, `lwc/`, `flows/`, `classes/` |

Then print a 3-line readout to chat (replace bracketed values with what you actually found):

```
Found:
  • persona-pack.md — [account name, primary persona]
  • schema-blueprint.md — [Salesforce cloud]
  • force-app — [N] objects, [M] LWCs deployed
```

Apply fail-fast logic:

- **All 3 present** → proceed normally to Stage 2.
- **Exactly 1 missing** → proceed, but render a `.gap-warning` block in the output header noting what's missing and which feature degrades:
  - Discovery missing → no verbatim quotes; pains derived from schema blueprint persona section
  - Schema blueprint missing → cloud-native conventions can't be enforced; rely on deployed objects only
  - `force-app/` missing → no feasibility tagging; no duplicate-skip logic
- **2 or 3 missing** → stop. Print exactly which are missing and which upstream skill produces each (`discovery-to-demo-connector`, `schema-blueprint-cloud-native`, `salesforce-oneshot-demo-builder`). No HTML output.

### Stage 2 — Diagnose

Build a working-set table the rest of the skill reasons over. This becomes the "What I'm working with" panel in the HTML output.

1. **Top 5 persona pains.** Pull from the Persona Pack's "Pains and success metrics" sections and verbatim quotes. Each pain item: `<persona role>` + `<verbatim quote if available, else paraphrased pain>` + `<source citation if available>`. If discovery is missing, derive pains from the schema blueprint's persona/pain sections.
2. **Already-built LWCs.** For each folder under `force-app/main/default/lwc/`, capture the bundle name and a 1-line stated purpose (read the `.js` header comment or infer from the HTML title/markup). You'll use this to skip duplicates in Stage 3.
3. **Available data surface.** Enumerate objects + their key fields:
   - ✅ deployed (present in `force-app/main/default/objects/`)
   - ⚠️ in blueprint but not yet deployed
   - ❌ neither (these silently filter out candidate patterns at Stage 3 — never surface them)
4. **Cloud + persona** — pulled from the schema blueprint's header.

### Stage 3 — Match

Consult `references/wow-patterns.md`. Read it now if you haven't already — the catalog is organized by category:

- **§0 Foundational Building Blocks** — table-stakes patterns. Don't require a quoted pain.
- **§1–§7 Pain-driven categories** (Visibility, Coordination, Risk & SLA, Growth & Funnel, Engagement & Relationship, Decisioning & NBA, Data Quality & Operational Hygiene) — each pattern is matched to a specific persona pain.
- **§8 Community & Expression** — creative patterns. These typically need an industry framing (the catalog lists 3 framings per pattern).

Every pattern carries a `Complexity:` tag (`simple` / `medium` / `wow`) used during Stage 4 bucket-balancing.

For each candidate pattern:

- **Drop** if its `Min data shape` requires objects/fields tagged ❌. (Silent — don't surface.)
- **Drop** if it duplicates an already-built LWC by name or stated purpose. (Surface this in the working-set panel as a `.skip-note`.)
- **Keep** otherwise as a candidate, tagging feasibility:
  - ✅ ready — all required objects/fields are deployed
  - ⚠️ minor schema add — required objects/fields are in the blueprint but not yet deployed

For pain-category patterns, also tag each candidate with the persona pain it answers (so Stage 5 scoring has something to grade against). Foundational and creative patterns don't need this tag.

### Stage 4 — Compose 10 suggestions

Pick **10 candidates** balanced across buckets. Build the batch in this order:

1. **3 foundational** — pull from §0 (Action Launcher, Engagement Overview Tiles, Activity Timeline, Status Stepper, Quick Detail Panel, Inline Quick-Edit Form, Related Records Strip). These don't need a persona pain — they're table-stakes UX. Pick the three that best fit the deployed objects and any obvious gaps in the existing LWCs (e.g., if there's a heavy record page with no quick-action panel, propose Action Launcher).
2. **3 wow** — highest-fit candidates from §1–§7 tagged `Complexity: wow`. These are the headline analytical pieces. Each one MUST cite a verbatim or paraphrased pain.
3. **2 creative** — pick from §8. For each, choose the right industry framing from the pattern's framings list (church/nonprofit → "Prayer Wall"; banking → "Customer Story Wall"; retail/F&B → "Community Kudos Board"; etc.). If no framing fits the demo's industry exactly, pick the closest and adapt the language naturally.
4. **2 wildcards** — best raw-fit candidates not yet chosen, regardless of bucket. These often fall in `medium` complexity from §1–§7.

**Hard variety constraints across the 10 cards:**

- **≥4 different placements** (don't return 10 record-page components — mix in App Home, Utility Bar, Console workspace, Community, Record page)
- **≥4 different pain categories** (counting §0 and §8 as their own categories)
- **No more than 5 cards from any one complexity tier** (forces the simple/medium/wow mix)

If your top 10 by raw fit doesn't satisfy these, widen the search (next-best within other categories or buckets) until it does.

For each card, you must produce:

- **Name** — concrete and persona-flavored (use the catalog's "Example name" or industry framing as inspiration, but tailor to this account when natural)
- **Pattern name** — exact name from the catalog (e.g., "Stage-Stuck Pulse", "Submittable Content Wall")
- **Bucket** — `Foundational` / `Wow` / `Creative` / `Wildcard` (used in the card header tag)
- **Complexity** — `simple` / `medium` / `wow` (from the pattern entry)
- **Persona + pain it answers** — with the verbatim quote if available. **For foundational patterns, replace this with a one-line "Baseline UX" rationale** (e.g., "Every record page benefits from a 4-tile metric summary"); no pain quote required.
- **Feasibility** — ✅ or ⚠️
- **Where it lives** — Record page (Object) | App home | Utility bar | Console action | Community
- **Key visual** — one-line description of the wow mechanic
- **Design direction** — one-line aesthetic direction for the final implementation (see Stage 4.5 for guidance)
- **Data** — `Object.field, Object.field…`, with ✅/⚠️ tags inline if relevant
- **Apex shape** — one-line method signature based on the catalog's "Typical Apex method," tailored to this org's actual objects
- **Interaction** — one-line on the primary user action (drilldown, drag-stage, click-filter, etc.)
- **Why it's wow** — 1–2 sentences on why this beats a stock SF report / list view / out-of-the-box component for this persona. (For foundational patterns, frame this as "why this baseline matters here" rather than "why it's wow.")
- **Mockup HTML** — actual rendered layout (see Stage 4.5)

#### Stage 4.5 — Render the mockup & design direction

**Design direction (one-liner per card):**

For each card, compose a one-line design direction that tells `oneshot-lwc-iteration` how the final LWC should *feel*. This line covers three things:

1. **Tone** — the emotional register (e.g., "calm and clinical", "dense and operational", "warm and inviting", "dramatic and data-rich")
2. **Theme** — light or dark, derived from the *viewing context* (banking ops dashboard used in a dim office → dark; a customer-facing community page → light; SRE-style monitoring → dark)
3. **Differentiator** — what makes this one unforgettable: a specific visual mechanic, spatial treatment, or typographic choice (e.g., "oversized monospace numerics with tight grid", "asymmetric 2-column with generous whitespace left", "single-accent amber pulse on stuck items")

Format: `"<tone> — <theme> — <differentiator>"`

Example: `"Dense and operational — dark theme — tabular monospace layout with amber row highlights for breached SLAs"`

**Anti-patterns for the design direction (from impeccable):**

- Never write "modern and clean" or "sleek and professional" — those are dead categories
- Never default every card to "dark with neon accents" — that's the AI color palette
- Never default every card to "light with blue accents" — that's stock Salesforce
- Vary the directions across the 10 cards — a batch with 10 identical "minimal dark theme" directions is useless

**Mockup rendering:**

For each card, write the actual visual mockup using the primitives in `templates/output.html` (search for "MOCKUP-ZONE PRIMITIVE EXAMPLES" near the bottom of the file). Mix and match: KPI tile grids, record-list rows with status pills, kanban columns, inline-SVG funnels/sparklines/heatmaps.

**Mockup constraints:**

- **Tonal styling.** Each mockup-zone gets a tonal background class based on its bucket (`tone-foundational`, `tone-wow`, `tone-creative`, `tone-wildcard`). This gives the reviewer a *hint* of the final mood without full brand theming.
- **No customer branding.** Don't apply the customer's logo, exact brand colors, or custom fonts to the mockup. The tonal hint is about emotional direction, not brand execution.
- **Inline SVG for charts** — no `<canvas>`, no JS-driven viz. Use the SVG examples in the template as starting points. Use OKLCH colors in SVG fills (the template examples show how).
- **Self-contained.** Use only the CSS classes already defined in the template. Do not add external `<link>` tags or scripts beyond what's in the template.
- **Realistic placeholder data.** Use names and amounts that read like the customer's industry (e.g., for a banking demo: "Erdenet Mining Corp", "₮4.2B"; for retail: "Cashmere Collection", "₮890K"). Generic placeholders ("Account 1", "$XXX") feel sloppy and undersell the layout.
- **No border-left/border-right accent stripes** on cards, rows, or callouts — this is a banned pattern (impeccable absolute ban #1). Use background tints, leading icons, or full borders instead.
- **No gradient text** — use solid colors only for text (impeccable absolute ban #2).
- **Vary layout composition** — don't render 10 identical card grids. Use asymmetric layouts, varied column counts, mixed spatial treatments across the 10 mockups.

### Stage 5 — Rank & recommend

Score each idea on three axes (1–5 each):

- **persona_fit** — how directly the pattern answers a quoted/documented pain. 5 = directly cites a verbatim quote and fixes that exact pain; 1 = generic alignment with persona category. **Foundational patterns score persona_fit = 3 by default** ("baseline UX everyone benefits from") unless they specifically address a quoted pain (e.g., Action Launcher when the persona explicitly mentioned tab-switching).
- **feasibility** — ✅ ready (5) / ⚠️ minor schema add (3). Lower scores aren't possible — patterns needing missing schema were silently dropped at Stage 3.
- **distinctness** — does it show something stock SF reports/dashboards can't? 5 = clearly differentiated (live drag, animated SVG, geospatial, real-time, creative wall, gradient carousel); 3 = solid Lightning patterns with thoughtful composition (foundational utilities); 1 = could've used a standard dashboard.

Total = sum (max 15). The highest scorer in the **Wow bucket** is **🏆 Build first** — even if a foundational card edges it on raw total, the headline of the demo is what we're surfacing as the next thing to invest in. (If no wow-bucket candidate scored above 10, fall back to the highest overall.)

Ties broken by: highest persona_fit, then feasibility, then distinctness.

The 10 cards are emitted in ranked order by total score (highest first), with the bucket tag visible on each so the user can scan the foundational/wow/creative mix at a glance.

### Stage 6 — Render the HTML and emit handoff

1. **Copy the template.** Read `templates/output.html` and substitute every `{{PLACEHOLDER}}`:
   - `{{ACCOUNT_NAME}}`, `{{PRIMARY_PERSONA}}`, `{{SF_CLOUD}}`, `{{TIMESTAMP}}`
   - `{{GAP_WARNINGS}}` — render `<div class="gap-warning">…</div>` blocks for any missing input; empty string if all 3 present
   - `{{PAINS_LIST}}`, `{{BUILT_LWCS_LIST}}`, `{{DATA_SURFACE_LIST}}`
   - `{{SUGGESTION_CARDS}}` — render the per-card template (in the comment block at the bottom of `templates/output.html`) **10 times**, in ranked order. Each card MUST include its bucket tag (Foundational / Wow / Creative / Wildcard) and complexity tag (simple / medium / wow) in the header next to the pattern name.
   - `{{BUILD_FIRST_NUM}}`, `{{BUILD_FIRST_NAME}}`, `{{BUILD_FIRST_REASON}}` (one line on why this won — usually "highest-scoring wow with a directly-quoted pain")
   - `{{HANDOFF_PROMPT}}` — see below
2. **Write the file** to `<demo-dir>/docs/lwc-suggestions/YYYY-MM-DD-HHMM-<account-slug>.html` (or `docs/lwc-suggestions/...` at project root if `<demo-dir>` is `.`). Create the directory if it doesn't exist. Use the current date/time. Slug the account name (lowercase, hyphens, no spaces).
3. **Compose the handoff prompt** — a single line, copy-pasteable into a fresh `oneshot-lwc-iteration` invocation:

   ```
   Build the '<Name>' LWC: <one-line pain or baseline-UX rationale>. Use objects <X, Y>; render as <pattern>. Place on <location>. Key interaction: <one-line>. Design direction: <design-direction one-liner>.
   ```
4. **Print to chat — exactly 2 lines:**

   ```
   ✓ 10 LWC suggestions written to docs/lwc-suggestions/<filename>.html
   🏆 Build first: #<N> — <Name>
   ```

   No further commentary in chat. The HTML file is the artifact; the user reviews there.

## Guardrails

1. **Bucket quotas** (Stage 4) — 3 foundational + 3 wow + 2 creative + 2 wildcard, in that order. If a bucket can't be filled (e.g., no creative pattern fits the deployed objects), promote the slot to a wildcard rather than ship fewer than 10 cards. Document the substitution in the working-set panel.
2. **Variety enforcement** (Stage 4) — ≥4 placements, ≥4 pain categories (counting §0 and §8 as their own categories), no more than 5 cards from any one complexity tier. If matching produces a homogenous set, widen the search rather than ship homogenous.
3. **Foundational patterns skip pain grounding** — patterns from §0 (Foundational Building Blocks) don't require a verbatim or paraphrased pain. Use the "Baseline UX" framing instead. Do NOT extend this exemption to §1–§7 or §8 patterns — those still must cite a pain.
4. **Already-built duplicates** — drop and pick the next-best alternative; surface the skip in the working-set panel so the user knows you noticed.
5. **Silent ❌ filtering** — patterns requiring objects/fields not deployed *and* not in the blueprint are silently dropped at Stage 3. Don't surface them, don't apologize for them.
6. **Creative-pattern industry framing** — when a creative pattern from §8 is included, the card MUST use the right industry framing from the pattern's "Industry framings" list (e.g., for a church demo use "Prayer Wall", not "Submittable Content Wall"). The catalog name stays in the pattern-tag chip; the card name uses the framed name.
7. **Fresh each run** — never read prior runs in `docs/lwc-suggestions/`. Each invocation is a clean read against current discovery + schema + force-app state. The timestamp in the filename ensures multiple runs don't overwrite.
8. **No code generation, ever.** This skill produces one HTML file (review artifact) and the one-line handoff prompt. It does NOT write Apex, LWC bundles, `objects/*.object-meta.xml`, or anything in `force-app/`. That's `oneshot-lwc-iteration`'s job, and conflating the two collapses the iteration loop the user is deliberately running.

## File map

```
~/.claude/skills/lwc-suggestion/
├── SKILL.md                       — this file
├── references/
│   └── wow-patterns.md            — the curated visual-pattern catalog (read at Stage 3)
└── templates/
    └── output.html                — the HTML output skeleton (read at Stage 6)
```

## How this fits into the demo-build loop

Typical sequence:

1. `discovery-to-demo-connector` → produces `persona-pack.md` + `demo-spec-seed.md`
2. `schema-blueprint-cloud-native` → produces the schema blueprint
3. `salesforce-oneshot-demo-builder` → scaffolds the org (objects, base LWCs, sample data)
4. **`lwc-suggestion`** (this skill) → ideates 10 ranked components across foundational / wow / creative / wildcard buckets → user picks one (or several)
5. `oneshot-lwc-iteration` → builds the chosen component
6. (Loop steps 4–5 until the user is satisfied with the demo)

Steps 4–5 are designed to alternate. This skill stays narrow on purpose so the loop stays fast. The 10-card output gives the user a balanced menu — typically they'll build the 🏆 wow first, then circle back next iteration to grab a foundational or creative card.
