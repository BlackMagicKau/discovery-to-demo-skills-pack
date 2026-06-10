---
name: build-log-generator
description: Generate or update a BUILD_LOG.md file for a Salesforce demo project. Use this skill whenever the user asks for a build log, wants to document what's been built, needs an LWC placement guide, or says things like "write a build log", "document the components", "update the build log", "what have we built so far". Also use when the user finishes building multiple components and needs a summary of deployed metadata with placement instructions.
---

# Build Log Generator

Produce a `BUILD_LOG.md` for a Salesforce demo project that serves as both a deployment reference and an LWC placement guide for Lightning App Builder. The format is optimized for quick scanning during demo prep — an SE should be able to open this file and know exactly what goes where.

## When to use

- After building multiple LWC components and wanting a consolidated reference
- When the user asks "what have we built?" or "document the project"
- When starting a new demo iteration and needing to capture current state
- When updating an existing BUILD_LOG after adding new components

## Workflow

### Step 1 — Identify the demo project

Resolve the demo directory (`<demo-dir>`) — the folder containing `force-app/`. If ambiguous, ask the user. The BUILD_LOG goes one level above the SFDX project root (the parent folder that holds the demo subfolder), unless the user specifies otherwise.

Also identify:
- The org alias (check `sfdx-project.json` or recent deploy commands in shell history)
- The Salesforce cloud (check `schema-blueprint.md` or infer from objects)
- Any shared-org context (e.g., "same org as retail demo")

### Step 2 — Scan the project

Walk `<demo-dir>/force-app/main/default/` and enumerate:

| Metadata type | Path | What to extract |
|---|---|---|
| Custom objects | `objects/*/` | Object API names (skip standard objects unless they have custom fields) |
| Custom fields | `objects/*/fields/*.field-meta.xml` | Field API names grouped by object |
| LWC bundles | `lwc/*/` | Bundle name, `.js-meta.xml` targets, masterLabel, description |
| Apex classes | `classes/*.cls` | Class name, check for `@AuraEnabled` methods |
| FlexiPages | `flexipages/*.flexipage-meta.xml` | Page name, template type, component references |
| Permission sets | `permissionsets/` | Names |
| Tabs | `tabs/` | Names |
| Layouts | `layouts/` | Names |
| Flows | `flows/` | Names |
| Data seeder scripts | `scripts/apex/` | Script names and inferred purpose |

Also check for:
- `schema-blueprint.md` (at project root or `references/`)
- `discovery/` folder (persona-pack, demo-flow, demo-spec-seed)
- `docs/lwc-suggestions/` (suggestion HTMLs)

### Step 3 — Classify LWC placements

For each LWC bundle, determine its page target by reading its `.js-meta.xml`:

| Target in meta.xml | Page type |
|---|---|
| `lightning__AppPage` | App Home Page |
| `lightning__HomePage` | Home Page |
| `lightning__RecordPage` | Record Page (check `<objects>` for which object) |
| `lightning__Tab` | Custom Tab page |
| `lightning__UtilityBar` | Utility Bar |

Cross-reference with FlexiPages to determine which components are already placed and where.

For record-page components, determine the recommended region:
- Components with wide layouts (grids, charts, tables, kanban) → Main region
- Components with narrow/vertical layouts (timelines, action panels, feeds) → Right sidebar
- Read the HTML template to assess width requirements if unclear

### Step 4 — Write the BUILD_LOG

Use this exact structure. Every section is required unless explicitly empty (e.g., no Flows = omit Flows section).

```markdown
# [Demo Name] — Build Log

**Org:** `[org-alias]`
**Cloud:** [Salesforce Cloud] ([edition/namespace notes])
**Shared with:** [other demos in same org, or "standalone"]
**[Segment/context note if applicable]**
**Last deployed:** [date]

---

## LWC Placement Guide

### [Page Name 1] Record Page
| Component | Region | Notes |
|-----------|--------|-------|
| `componentName` | Main (full width, top) | [one-line: what it does + any visibility rules] |
| `componentName` | Right sidebar (top) | [one-line description] |

### [Page Name 2] Record Page
| Component | Region | Notes |
|-----------|--------|-------|
| ... | ... | ... |

### App Home Page (`FlexiPageName` FlexiPage)
| Component | Region | Notes |
|-----------|--------|-------|
| `componentName` | Main (full width) | [description]. Tab: `Tab_Name` |

---

## Pending / Next Steps

- [ ] [actionable items: place LWCs, create flows, seed data, etc.]

---

## Schema Summary

| Metric | Count |
|--------|-------|
| Custom objects | N |
| Custom fields (total) | N |
| Standard objects extended | N ([list]) |
| Permission sets | N |
| Custom tabs | N |
| FlexiPages | N |
| Apex controllers | N |
| LWC bundles | N |

---

## Custom Objects

| Object | Purpose |
|--------|---------|
| `Object_API__c` | [one-line purpose] |

---

## Standard Objects Extended

| Object | Custom Fields |
|--------|--------------|
| **Object** | Field1__c, Field2__c, ... |

---

## LWC Suggestion Backlog

[If docs/lwc-suggestions/ exists, list the most recent suggestion file and its ranked items]

---

## Key Architectural Decisions

1. **[Decision]** — [rationale]

---

## Data Seeder Scripts

| Script | Purpose |
|--------|---------|
| `script_name.apex` | [one-line purpose] |

---

## Build History (reverse chronological)

### N. [Build Title] ([date])

| Component | What it does |
|-----------|--------------|
| `componentName` | [one-line description of what was built/changed] |

[Brief note about what else was included in this build phase]

---

## Deployment Notes

- **CLI prefix required:** [if any]
- **Target org alias:** `[alias]`
- **Deploy command:** `[full command]`
- **Permission set assignment:** `[full command]`
```

### Formatting rules

1. **LWC Placement Guide comes first** — it's the most-referenced section during demo prep. An SE opening the file wants to know "what do I put where" immediately.

2. **Region descriptions use natural language**, not CSS grid coordinates:
   - `Main (full width, top)` / `Main (full width, below X)` / `Main (left column)`
   - `Right sidebar (top)` / `Right sidebar (middle)` / `Right sidebar (bottom)` / `Right sidebar (below X)`

3. **Notes column is a single line** — what the component does + any visibility/filter rules. If a component should only appear for certain record types or field values, note it here (e.g., "Visibility: Segment__c = Corporate").

4. **Group by page type** — all components for one page in one table. Pages ordered: Record pages first (alphabetical by object), then App Home, then Utility Bar, then other.

5. **Build History is reverse chronological** — newest first. Each entry gets a sequential number (highest = newest). Include the date. Use the component table format for LWC builds; use prose for schema-only or data-only changes.

6. **Pending/Next Steps** uses checkbox format — makes it scannable and lets the user track progress.

### Step 5 — Update vs Create

**If BUILD_LOG.md already exists:**
- Read it first
- Preserve existing Build History entries (append new ones at the top with the next number)
- Update the LWC Placement Guide with any new components
- Update counts in Schema Summary
- Update the Suggestion Backlog if a new suggestion file exists
- Add new Pending items if applicable

**If creating fresh:**
- Write all sections from scratch based on scan results
- Build History starts at "### 1. Initial Build"

### Step 6 — Print confirmation

After writing, print exactly:

```
BUILD_LOG.md written to [path]
[N] LWCs documented across [M] pages
```

## Guardrails

- Never invent component descriptions — read the actual `.js-meta.xml` description or infer from the HTML markup.
- Never guess placements — derive from `<target>` tags and FlexiPage references.
- If a component's ideal region is ambiguous, note both options in the Notes column: "Main or Right sidebar depending on page width"
- Don't include the dummy/scaffolding LWC (the one matching the project folder name) in the placement guide.
- Keep the file under 300 lines for new projects. It'll grow naturally with Build History.
