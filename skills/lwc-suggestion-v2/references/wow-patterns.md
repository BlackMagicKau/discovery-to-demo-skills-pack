# Wow-Pattern Catalog

A curated bank of LWC visual patterns the `lwc-suggestion` skill draws from during the **Match** stage. Patterns are organized by **pain category** so suggestions start from the customer pain, not from the visual.

## How this catalog is used

For each persona pain extracted in the Diagnose stage, the skill scans the matching pain category below and picks candidate patterns whose `Min data shape` is satisfied by the available data surface. Already-built duplicates are dropped. Patterns whose required data is neither deployed nor in the blueprint are silently filtered out.

The skill then balances the final batch of 10 suggestions across complexity tiers (`simple` / `medium` / `wow`) and pain categories so the output is varied — a few foundational components a developer can ship in 30 minutes, a couple of headline analytical pieces, and one or two creative/community moments that earn a screenshot.

## Per-pattern entry shape

Every entry uses this fixed shape so the match step is mechanical:

```
### <Pattern name>
- One-liner: <≤20 words on what it does>
- Best for personas: <e.g., "exec / ops leader / front-line rep">
- Visual essence: <≤25 words on the wow mechanic>
- Min data shape: <minimum object/field requirements>
- Typical Apex method: <one-line signature>
- Placement options: <App home | Record page | Utility bar | Console action | Community>
- Complexity: simple | medium | wow
- Don't use when: <one-line anti-pattern>
- Example name: <concrete naming inspiration>
- Industry framings: <only for creative patterns — list 3 industry-specific renames>
```

**Complexity tag definitions:**

- **simple** — A junior dev can build this in 1–2 hours. Standard SLDS components, one Apex method, no inline SVG, no animation beyond `transition`. Foundational — the kind of building block every record page should have.
- **medium** — Half a day to a day. May include one custom CSS layout (grid/flex composition), one inline SVG chart, or one bespoke interaction (drag, slide-out, expand). Stretches a developer but doesn't require a designer.
- **wow** — A full day or more. Inline SVG with custom geometry, animated transitions, drag-and-drop persistence, or a cohesive multi-region custom layout. The screenshot-worthy stuff. The headline of the demo.

## Bucket quotas (skill-level)

When the skill composes the final 10 suggestions, it tries to hit:

- **3 foundational** — the building blocks (Action Launcher, KPI Tiles, Activity Timeline, Quick Detail Panel, Status Stepper, etc.). These don't need a quoted persona pain to be included — they're table stakes for any record page.
- **3 wow** — the headline analytical / visual pieces that anchor the demo (Sankey, Cohort Grid, Heatmap, Drag Kanban, Coverage Map, etc.).
- **2 creative/community** — patterns from the Community & Expression category, framed for the demo's industry.
- **2 wildcards** — best raw-fit candidates not already chosen, regardless of bucket. Surfaces the "I didn't think of that" picks.

## Living-catalog rule

When a future engagement uses a wow pattern not in this catalog, append it under the appropriate category using the shape above. Don't re-create existing patterns — refine in place.

---

## 0. Foundational Building Blocks

*Table-stakes patterns for any record page or app home. These don't need to be motivated by a quoted pain — every demo has at least a few of these, because every Salesforce screen does. Tagged `simple` or `medium`.*

### Action Launcher

- One-liner: A small panel of branded quick-action buttons pinned near the top of a record page.
- Best for personas: front-line rep, support agent, account manager, ops manager
- Visual essence: 4–6 pill buttons in a 2-column grid, paired with leading icons; primary action solid-filled, secondary actions outlined; one-line subtitle above explaining the panel's purpose.
- Min data shape: any record page — actions can be Flow launches, Apex invocations, screen flows, or Quick Actions
- Typical Apex method: typically zero Apex; uses `lightning/flowSupport` or `NavigationMixin.GenerateUrl` to fire actions
- Placement options: Record page (any), Console workspace
- Complexity: simple
- Don't use when: the standard page header already exposes the same actions clearly (e.g., out-of-the-box Highlights Panel)
- Example name: "Quick Actions Panel"

### Engagement Overview Tiles

- One-liner: A row of 3–5 colorful icon-and-number tiles summarizing key metrics for a record.
- Best for personas: account manager, customer-success rep, exec, front-line rep
- Visual essence: each tile is a rounded card with a colored icon-square (different color per tile), a large bold number, a label, and a one-line subtext (e.g., "66% attendance"); responsive grid that reflows at narrow widths.
- Min data shape: any parent record with countable/sumable child relationships (Cases, Activities, Donations, Sessions, etc.)
- Typical Apex method: `@AuraEnabled(cacheable=true) OverviewWrapper getEngagementOverview(Id recordId)`
- Placement options: Record page (Account, Contact, custom parent), App home
- Complexity: simple
- Don't use when: tile values are all the same shape — the visual variety only earns its keep when the metrics are categorically distinct
- Example name: "Engagement Overview"

### Activity Timeline

- One-liner: A vertical chronological feed of recent record-related events, each line lightly icon-coded by event type.
- Best for personas: front-line rep, manager, customer-success lead, account manager
- Visual essence: one row per event; circular icon-badge on the left tinted by event type (green = task, purple = meeting, blue = membership change); two-line content (action + date in DD/MM/YYYY); subtle hairline divider between rows; clickable record references in the body color the brand link color.
- Min data shape: any object with a CreatedDate / ActivityDate and a relatable parent reference (Task, Event, FeedItem, Custom__c)
- Typical Apex method: `@AuraEnabled(cacheable=true) List<TimelineEntry> getRecentActivity(Id recordId, Integer limitN)`
- Placement options: Record page (Account, Contact, parent), Utility bar
- Complexity: simple
- Don't use when: there's no real activity volume — an empty timeline reads worse than no component at all
- Example name: "Recent Activity"

### Status Stepper

- One-liner: A horizontal sequence of stage chips showing where a record is in a defined process, with the current step highlighted.
- Best for personas: front-line rep, applicant, customer-success rep, ops manager
- Visual essence: 4–6 pill-shaped step chips connected by hairlines; completed steps filled green; current step ringed and bold; future steps muted gray; a one-line "next action" caption below.
- Min data shape: any object with a status/stage picklist (Case, Opportunity, Application__c, Custom__c)
- Typical Apex method: `@AuraEnabled(cacheable=true) StepperWrapper getStepperState(Id recordId)`
- Placement options: Record page (any), Community
- Complexity: simple
- Don't use when: stages are non-linear or a real Path component already covers the page (overlap)
- Example name: "Onboarding Steps"

### Quick Detail Panel

- One-liner: A compact right-rail panel surfacing 5–7 key fields about the current record in a clean, scannable layout.
- Best for personas: front-line rep, account manager, support agent
- Visual essence: vertical stack of label–value pairs; labels in muted small caps, values in bold ink; one or two values rendered as colored chips (status, tier); an optional avatar/photo at top.
- Min data shape: any record with multiple high-signal fields the rep references constantly
- Typical Apex method: typically `@wire(getRecord)` with explicit field list — no Apex
- Placement options: Record page (any sidebar slot), Console workspace
- Complexity: simple
- Don't use when: the standard SLDS Highlights Panel already shows these fields prominently
- Example name: "At-a-Glance"

### Inline Quick-Edit Form

- One-liner: A 2–3 field mini-form embedded in a card so users can update key values without opening a modal.
- Best for personas: front-line rep, ops admin, account manager
- Visual essence: card with one or two `lightning-input-field` components and a save button; a discreet "saved ✓" toast/state on success; optional "history of edits" mini-list below.
- Min data shape: any record with a small set of frequently-updated fields (Stage, Owner, Next Step)
- Typical Apex method: typically uses `lightning/uiRecordApi` `updateRecord` — no custom Apex
- Placement options: Record page (any)
- Complexity: simple
- Don't use when: the fields are governed by validation rules or approval flows — silent saves can mask errors
- Example name: "Quick Update"

### Related Records Strip

- One-liner: A horizontal scrolling row of related child records rendered as small cards with a thumbnail or icon.
- Best for personas: account manager, customer-success rep, member-services rep
- Visual essence: horizontal flex container with a `overflow-x: auto`; each card has a thumbnail/avatar + 2-line text + a small status pill; arrow controls fade in on hover for desktop scrolling.
- Min data shape: any parent record with a related list of "browsable" children (Products on a Quote, Orders on a Contact, Sessions attended, etc.)
- Typical Apex method: `@AuraEnabled(cacheable=true) List<ChildCard> getRelatedStrip(Id recordId, String childObject)`
- Placement options: Record page (any)
- Complexity: simple
- Don't use when: there are fewer than ~4 children — a flat list reads better at low cardinality
- Example name: "Recent Orders"

---

## 1. Visibility

*"I can't see what's happening across my book / portfolio / region."*

### Portfolio Heatmap

- One-liner: Color-graded grid of accounts/regions/segments showing a single key metric at a glance.
- Best for personas: exec, regional leader, ops leader
- Visual essence: Dense rectangular grid with each cell tinted on a perceptual color ramp; hover surfaces drilldown values; click navigates to the underlying record.
- Min data shape: any parent object (Account, Region__c, Territory) with a numeric child rollup or summable child amount
- Typical Apex method: `@AuraEnabled(cacheable=true) HeatmapWrapper getPortfolioHeatmap(String groupingField, String metric)`
- Placement options: App home, Record page (parent object)
- Complexity: wow
- Don't use when: fewer than ~12 cells worth of data — at low cardinality a list view reads better
- Example name: "Portfolio Health Heatmap"

### Animated Pipeline Flow

- One-liner: Inline-SVG funnel/pipeline where stage widths animate from current to projected based on a slider or filter.
- Best for personas: sales leader, RevOps, exec
- Visual essence: Horizontal stages with proportional bars; a small sparkline above each stage shows 12-week trend; transitions are CSS-animated when the user changes the filter.
- Min data shape: object with a Stage picklist + Amount (Opportunity, Lead, Case)
- Typical Apex method: `@AuraEnabled(cacheable=true) PipelineWrapper getPipelineFlow(String accountFilter, Integer weeksBack)`
- Placement options: App home, Record page (Account)
- Complexity: wow
- Don't use when: stages are not meaningfully ordered — use a heatmap instead
- Example name: "Pipeline Flow Live"

### Geospatial Coverage Map

- One-liner: SVG map of regions/territories tinted by a chosen metric, with named hotspots.
- Best for personas: field sales, ops leader, exec
- Visual essence: Static SVG of geography (country/region) with regions filled by a heat metric; clickable regions filter the rest of the page.
- Min data shape: any object with a geographic field (BillingState, Region__c, Country)
- Typical Apex method: `@AuraEnabled(cacheable=true) Map<String,Decimal> getRegionMetrics(String metric)`
- Placement options: App home, Community
- Complexity: wow
- Don't use when: business is not geographically distributed (single-city ops)
- Example name: "Territory Performance Map"

### Radial KPI Wall

- One-liner: A wall of radial gauges, each showing one KPI's actual-vs-target with conditional color and click-to-drill behavior.
- Best for personas: exec, business unit leader
- Visual essence: 4–8 SVG donut/radial gauges in a responsive grid; each gauge has a center value + target arc; under-target gauges turn amber/red.
- Min data shape: any aggregable numeric metrics with associated target values (configurable or stored)
- Typical Apex method: `@AuraEnabled(cacheable=true) List<KpiTile> getKpiWall(String accountFilter)`
- Placement options: App home, Record page (Account hero)
- Complexity: medium
- Don't use when: there's only one KPI to show — a single big-number tile is plenty
- Example name: "Executive KPI Wall"

---

## 2. Coordination

*"We're stepping on each other / dropping handoffs / no single source of truth on who owns what."*

### Drag-Stage Kanban

- One-liner: Kanban board across stages where rows are records and dragging persists the stage change to the database.
- Best for personas: ops manager, front-line rep, project lead
- Visual essence: Columns per stage with stacked cards; drag-and-drop with optimistic UI; column counts and totals update live.
- Min data shape: any object with a Stage picklist (Opportunity, Case, Custom__c)
- Typical Apex method: `@AuraEnabled List<RecordDTO> getKanbanRecords(String objectName)` plus `@AuraEnabled void updateStage(Id recordId, String newStage)`
- Placement options: App home, Record page (parent object), Console workspace
- Complexity: wow
- Don't use when: stages are read-only or governed by approval flows — drag persistence will break the audit trail
- Example name: "Workstream Kanban"

### Swimlane Timeline

- One-liner: Horizontal timeline grouped into swimlanes (by owner / team / persona) with each work item as a draggable bar.
- Best for personas: program manager, ops leader, account team lead
- Visual essence: Time on the X axis, swimlanes on the Y; bars sized by duration; today line highlighted; overlapping bars surface conflicts.
- Min data shape: any object with start + end date fields and an owner/team grouping field
- Typical Apex method: `@AuraEnabled(cacheable=true) List<TimelineItem> getSwimlane(Date windowStart, Date windowEnd)`
- Placement options: App home, Record page (Account, Project__c)
- Complexity: wow
- Don't use when: items don't have meaningful durations — a kanban or list reads better
- Example name: "Account Team Timeline"

### Live Activity Feed

- One-liner: Vertically scrolling feed of recent records/events across the team, with type icons and time-since-now.
- Best for personas: front-line rep, manager, customer-success lead
- Visual essence: Compact two-line entries with leading icon and trailing relative time; new entries fade in at the top; filter pills above the feed.
- Min data shape: any object with CreatedDate and an owner/account/contact reference (Task, Event, FeedItem, Custom__c)
- Typical Apex method: `@AuraEnabled(cacheable=true) List<ActivityItem> getRecentActivity(Integer limitN, List<String> typeFilters)`
- Placement options: Utility bar, Record page (Account), Community
- Complexity: medium
- Don't use when: signal-to-noise is low — without filtering this becomes wallpaper. Note: at the simpler end (no filtering, single record context), use the foundational `Activity Timeline` instead.
- Example name: "Pulse Feed"

### Handoff Whiteboard

- One-liner: A multi-column board representing handoff stages between teams, with cards showing time-in-stage and an SLA indicator.
- Best for personas: ops manager, customer-success leader
- Visual essence: Columns for Sales / Onboarding / Support / Renewal; each card colored by dwell time; cards aging past SLA pulse subtly.
- Min data shape: any object that traverses team-owned stages (Opportunity → Onboarding__c → Account)
- Typical Apex method: `@AuraEnabled(cacheable=true) HandoffWrapper getHandoffBoard(String accountFilter)`
- Placement options: App home, Record page (Account)
- Complexity: wow
- Don't use when: handoffs are linear and atomic (no dwell time) — a status indicator is enough
- Example name: "Handoff Whiteboard"

---

## 3. Risk & SLA

*"Things slip and we find out too late."*

### Stage-Stuck Pulse

- One-liner: Highlight records that have been stuck in a stage longer than a threshold, with a pulsing visual indicator.
- Best for personas: sales manager, ops leader, RevOps
- Visual essence: List of stuck records with the stuck duration in days; the row's left border pulses (CSS animation) when over threshold; click drills to record.
- Min data shape: any object with a Stage picklist + LastStageChangeDate or OpportunityFieldHistory access
- Typical Apex method: `@AuraEnabled(cacheable=true) List<StuckRecord> getStuckRecords(Integer thresholdDays)`
- Placement options: App home, Record page (Account), Utility bar
- Complexity: medium
- Don't use when: stage durations vary wildly by deal size — a single threshold misleads
- Example name: "Stage-Stuck Pipeline Pulse"

### SLA Countdown Strip

- One-liner: A strip of cases/tickets sorted by remaining SLA, with countdown timers and traffic-light colors.
- Best for personas: support manager, customer-success rep, ops lead
- Visual essence: Horizontal strip of compact cards with a live countdown (HH:MM); cards turn yellow at 25% remaining, red at 0; click opens the case.
- Min data shape: Case (or Custom__c) with an SLA target datetime field
- Typical Apex method: `@AuraEnabled(cacheable=true) List<SlaCard> getSlaCards()` (LWC computes countdowns client-side from server-provided target times)
- Placement options: Utility bar, Console workspace
- Complexity: medium
- Don't use when: SLAs aren't tracked or are calendar-day rather than wall-clock — the timer reads as theatre
- Example name: "SLA Burn-Down Strip"

### Anomaly Callout Banner

- One-liner: A persistent banner that surfaces a single most-important risk (revenue dip, churn signal, missed forecast) with one-click drill.
- Best for personas: exec, sales leader, customer-success leader
- Visual essence: Full-width banner with bold metric + delta + a "Why?" link that expands to show the contributing records.
- Min data shape: any metric with a baseline (rolling avg, prior period, target) and a list of attributable records
- Typical Apex method: `@AuraEnabled(cacheable=true) AnomalyWrapper detectTopAnomaly(String metricKey)`
- Placement options: App home, Record page (Account)
- Complexity: simple
- Don't use when: there's no meaningful baseline to compute deltas against
- Example name: "What Changed Today"

### Traffic-Light Risk Grid

- One-liner: Grid of accounts/cases tinted green/yellow/red by a composite risk score, with the contributing factors on hover.
- Best for personas: customer-success leader, account manager, exec
- Visual essence: Compact grid (one cell per account) with three-color tinting; tooltip lists factor contributions; click filters the rest of the page.
- Min data shape: Account (or Custom__c) with multiple component fields that combine into a score (usage, sentiment, days-since-touch, etc.)
- Typical Apex method: `@AuraEnabled(cacheable=true) List<RiskCell> getRiskGrid(String segmentFilter)`
- Placement options: App home, Record page (parent object)
- Complexity: medium
- Don't use when: there are fewer than ~10 accounts to grade — a list with badges is fine
- Example name: "Account Risk Grid"

---

## 4. Growth & Funnel

*"Where's the pipeline / where's the leakage / where do we double down?"*

### Conversion Funnel with Leakage Annotation

- One-liner: Vertical funnel with conversion percentages between stages and a leakage annotation showing where the biggest drop happens.
- Best for personas: marketing leader, sales leader, RevOps
- Visual essence: Trapezoidal stages stacked vertically with stage→stage conversion %; the worst transition is highlighted with an arrow + caption.
- Min data shape: any object that progresses through ordered stages (Lead, Opportunity, Application__c)
- Typical Apex method: `@AuraEnabled(cacheable=true) FunnelWrapper getConversionFunnel(Date windowStart)`
- Placement options: App home, Record page (Campaign)
- Complexity: medium
- Don't use when: stage population is too low to compute meaningful conversion rates
- Example name: "Conversion Funnel"

### Sankey Flow

- One-liner: Multi-node Sankey diagram showing how records flow between source → stage → outcome.
- Best for personas: marketing leader, RevOps, customer-success leader
- Visual essence: Inline-SVG Sankey with weighted bands; hover highlights a single flow path; click drills to the underlying records.
- Min data shape: any object with at least 3 categorical dimensions (LeadSource → Stage → Outcome) and a measurable count or sum
- Typical Apex method: `@AuraEnabled(cacheable=true) SankeyWrapper getSankey(String dimensions)`
- Placement options: App home
- Complexity: wow
- Don't use when: only 2 dimensions exist — a stacked bar reads better
- Example name: "Source-to-Outcome Sankey"

### Cohort Retention Grid

- One-liner: Triangular grid of cohorts (rows) over periods (columns) tinted by retention/expansion rate.
- Best for personas: customer-success leader, exec, product-led-growth lead
- Visual essence: Triangle of tinted cells; recent cohorts to the right; hover surfaces the absolute count behind the rate.
- Min data shape: any object with a customer creation/start date and a recurring measurable event (renewal, login, order)
- Typical Apex method: `@AuraEnabled(cacheable=true) CohortGrid getCohortGrid(String metricKey, Integer periods)`
- Placement options: App home
- Complexity: wow
- Don't use when: cohorts haven't matured (less than ~3 periods of data per cohort)
- Example name: "Cohort Retention Grid"

### Pipeline Coverage Ratio

- One-liner: Single oversized number showing pipeline-to-quota coverage with a colored ring and a stack of contributing components below.
- Best for personas: sales leader, RevOps, exec
- Visual essence: Center: a 3.5x font number (e.g., "2.7×"); ring colored green/amber/red by health threshold; below: stacked bars showing how each segment contributes.
- Min data shape: pipeline aggregable amount + a quota/target value
- Typical Apex method: `@AuraEnabled(cacheable=true) CoverageWrapper getCoverage(String segmentFilter)`
- Placement options: App home, Record page (Account hero)
- Complexity: simple
- Don't use when: there's no quota or coverage benchmark to compare against
- Example name: "Pipeline Coverage Ring"

---

## 5. Engagement & Relationship

*"Are accounts/customers actually healthy? Who do we have, and how warm are they?"*

### Account 360 Hero Panel

- One-liner: Single hero panel pinned to the top of an Account record, showing the 6 most-important relational signals at once.
- Best for personas: account manager, exec briefer, customer-success leader
- Visual essence: Header with logo placeholder + key facts; row of compact KPI tiles (lifetime value, sentiment, NPS, last touch, open opps, open cases); each tile is clickable and drills to its source.
- Min data shape: Account with related Opportunity, Case, Contact (and ideally an activity/sentiment summary)
- Typical Apex method: `@AuraEnabled(cacheable=true) AccountHeroWrapper getAccountHero(Id accountId)`
- Placement options: Record page (Account)
- Complexity: medium
- Don't use when: the account record page already has a heavy hero — would create vertical sprawl
- Example name: "Account 360 Hero"

### Relationship Graph

- One-liner: Interactive node-and-edge graph showing the customer's stakeholders, their relationships, and our coverage gaps.
- Best for personas: account exec, customer-success leader, ops leader
- Visual essence: SVG graph with stakeholder nodes (sized by influence), edges colored by relationship strength, gray nodes for "unmapped" people we know about but haven't engaged.
- Min data shape: Contact + Opportunity Contact Role (or custom relationship object), ideally with an influence/role attribute
- Typical Apex method: `@AuraEnabled(cacheable=true) GraphWrapper getStakeholderGraph(Id accountId)`
- Placement options: Record page (Account, Opportunity)
- Complexity: wow
- Don't use when: fewer than ~5 stakeholders mapped — a contact list is fine
- Example name: "Stakeholder Map"

### Sentiment Timeline

- One-liner: Time-series of sentiment scores derived from cases, calls, surveys, with annotated events (renewals, escalations).
- Best for personas: customer-success leader, account manager
- Visual essence: SVG line chart with sentiment on Y, time on X; vertical event markers (renewal date, escalation, exec briefing); clickable points open the source record.
- Min data shape: any source with a sentiment-bearing text field + datetime (Case, FeedItem, Call__c, Survey__c)
- Typical Apex method: `@AuraEnabled(cacheable=true) List<SentimentPoint> getSentimentTimeline(Id accountId, Integer monthsBack)`
- Placement options: Record page (Account)
- Complexity: medium
- Don't use when: there's no sentiment scoring pipeline (manual sentiment is too sparse)
- Example name: "Account Sentiment Timeline"

### Engagement Heat Calendar

- One-liner: GitHub-style year-view calendar where each day is tinted by engagement volume (touches, calls, opens).
- Best for personas: account manager, marketing rep, customer-success rep
- Visual essence: 7×52 grid of tinted cells; hover shows day total; click filters activities to that date.
- Min data shape: any activity-like object with a date (Task, Event, EmailMessage, Call__c)
- Typical Apex method: `@AuraEnabled(cacheable=true) Map<Date,Integer> getEngagementHeatmap(Id accountId)`
- Placement options: Record page (Account, Contact)
- Complexity: wow
- Don't use when: engagement volume is too low to fill in cells (< ~50 touches/year)
- Example name: "Engagement Heat Calendar"

---

## 6. Decisioning & Next-Best-Action

*"What should I actually do next?"*

### Next-Best-Action Card Stack

- One-liner: Vertical stack of action cards ranked by predicted lift, each with a one-tap action button and a "why" expander.
- Best for personas: front-line rep, customer-success rep, account manager
- Visual essence: Stacked cards with action title + lift estimate + persona/account context; primary CTA button on each; "Why?" expands the contributing signals.
- Min data shape: a scoring/recommendation source (custom Action__c, Einstein NBA, or Apex-computed) tied to a record
- Typical Apex method: `@AuraEnabled(cacheable=true) List<NbaCard> getNbaCards(Id contextId)`
- Placement options: Utility bar, Record page (Account, Lead, Opportunity)
- Complexity: medium
- Don't use when: there's no real ranking signal — a "checklist of standard motions" reads as marketing fluff
- Example name: "Next Best Action Stack"

### Scenario Slider

- One-liner: An interactive slider (or two) that lets the user shift assumptions and see projected outcomes update live.
- Best for personas: exec, RevOps, finance partner
- Visual essence: One or two range sliders for assumptions (close rate %, ramp time); below, a recomputed projection chart (revenue, headcount need) updates on slider change with a CSS transition.
- Min data shape: any aggregable forecast metric with at least one assumption parameter (close rate, average deal size, ramp)
- Typical Apex method: `@AuraEnabled(cacheable=true) Decimal computeScenario(Decimal closeRate, Decimal avgDealSize)`
- Placement options: App home
- Complexity: wow
- Don't use when: the projection model is a black box the user can't reason about
- Example name: "Forecast Scenario Sliders"

### Agent-Suggested Actions Rail

- One-liner: Inline rail showing Agentforce-suggested actions for the current record, each with confidence and accept/reject controls.
- Best for personas: front-line rep, support agent, account manager
- Visual essence: Horizontal rail of action chips with action label + confidence bar + accept/reject icons; accepted actions move into a "taken" tray.
- Min data shape: any record + a service that can return suggested actions (Agentforce action invocation or Apex stub)
- Typical Apex method: `@AuraEnabled List<SuggestedAction> getAgentSuggestions(Id contextId)` plus `@AuraEnabled void recordDecision(Id actionId, String decision)`
- Placement options: Record page (any), Console workspace
- Complexity: medium
- Don't use when: there's no actual recommendation engine wired up — would feel like a demo prop, not a workflow
- Example name: "Agent Action Rail"

---

## 7. Data Quality & Operational Hygiene

*"Our data is a mess and it's blocking us from running the play we should be running."*

### Clean-Your-Room Board

- One-liner: A board of records with missing/stale fields, grouped by what's wrong, with one-tap fix actions.
- Best for personas: ops admin, sales manager, customer-success leader
- Visual essence: Columns per issue type (missing email, no industry, stale last-touch); each card has a quick-edit popover so the user can fix without leaving the page.
- Min data shape: any object with multiple validation-relevant fields (Account, Contact, Lead)
- Typical Apex method: `@AuraEnabled(cacheable=true) HygieneWrapper getDataIssues(String objectName)` plus `@AuraEnabled void quickUpdate(Id recordId, String field, String value)`
- Placement options: App home, Utility bar
- Complexity: medium
- Don't use when: data hygiene isn't actually a stated pain — this won't wow anyone abstractly
- Example name: "Clean Your Room"

### Completeness Scorecard

- One-liner: A single account/record scorecard showing % field completeness across categories, with the missing fields listed and one-click fixable.
- Best for personas: account manager, ops admin
- Visual essence: Donut showing overall completeness; below, segmented bars for category subsections (firmographics, contacts, opportunities); missing-field chips below each bar are tappable to fix in place.
- Min data shape: any record with multiple optional fields grouped by category
- Typical Apex method: `@AuraEnabled(cacheable=true) ScorecardWrapper getCompleteness(Id recordId)`
- Placement options: Record page (Account, Opportunity)
- Complexity: medium
- Don't use when: most fields are required at validation — completeness will always be 100%
- Example name: "Account Completeness Scorecard"

### Duplicate Radar

- One-liner: Visual scan of likely duplicates with similarity scores and a side-by-side compare modal for merging.
- Best for personas: ops admin, marketing operations
- Visual essence: List of suspected duplicate pairs with match score badges; clicking opens a side-by-side comparison; merge button persists the resolution.
- Min data shape: Account/Contact/Lead with sufficient field overlap to compute similarity (name + domain + phone)
- Typical Apex method: `@AuraEnabled(cacheable=true) List<DupePair> getSuspectedDupes(String objectName)`
- Placement options: App home, Utility bar
- Complexity: medium
- Don't use when: standard SF Duplicate Rules are already exposing duplicates well — would duplicate platform behavior
- Example name: "Duplicate Radar"

---

## 8. Community & Expression

*"This isn't really a pain — it's a moment of identity, contribution, or social proof. Demo gold for B2C, member, volunteer, or community-led use cases."*

These patterns are **creative**: their value comes from emotional resonance and screenshot-ability, not analytical insight. They typically need to be framed for the demo's industry — a Prayer Wall in a church demo, a Customer Story Wall in fintech, a Kudos Board in retail. Each entry below lists 3 industry framings to make the cross-industry use explicit.

### Submittable Content Wall

- One-liner: A grid of member-contributed content cards, each with a category pill and a social-proof reaction count, plus a hero CTA at the top to submit your own.
- Best for personas: community member, ministry leader, customer-success leader, member-services manager
- Visual essence: dark hero banner with title + subtitle + rounded "Share Your X" CTA; below, a 2- or 3-column grid of soft pastel cards; each card has a category pill, a title, a 2-line description, optional "Answered" / "Featured" highlight ribbon, an author byline, and a reaction button with a count.
- Min data shape: a Case-like or Custom__c object with `Title`, `Description`, `Category` picklist, `Status` (e.g., Open / Answered / Featured), `Reaction_Count__c`, and a Contact author reference
- Typical Apex method: `@AuraEnabled(cacheable=true) List<WallCard> getWallEntries(String category, Integer limitN)` plus `@AuraEnabled void incrementReaction(Id entryId)`
- Placement options: Community, App home
- Complexity: wow
- Don't use when: there's no real submission volume or no moderation strategy — empty walls are tragic; spam-filled walls are worse
- Example name: "Prayer Wall"
- Industry framings:
  - Nonprofit/Church: **Prayer Wall** — categories: Health, Family, Spiritual Growth, Guidance, Financial; reaction = "Amen" with a praying-hands glyph; "Answered" ribbon for testimonies
  - Banking/Wealth: **Customer Story Wall** — categories: First Home, College Plan, Retirement, Business Launch, Recovery; reaction = "Inspired"; "Featured" ribbon for advisor-shared stories
  - Retail/F&B: **Community Kudos Board** — categories: Service, Ambience, Drink Quality, Sustainability; reaction = "Cheers"; "Featured" ribbon for store-team shoutouts

### Discover Carousel

- One-liner: A horizontal carousel of richly-styled gradient cards inviting members to explore opportunities, with a CTA button per card.
- Best for personas: community member, prospective volunteer, prospective student, prospective customer
- Visual essence: section header with a one-line tagline, then a row of filter pills above a horizontal-scroll carousel; each card has a colored gradient header (different per item) with an emoji/illustration and a "N spots open" pill, then a white body with title, description, time-commitment, team-size, tag chips, and two CTA buttons ("Learn More" + primary "I'm Interested"); a metrics strip below the carousel summarizing the catalog.
- Min data shape: any catalog-like Custom__c (Ministry__c, Course__c, Volunteer_Opportunity__c, Product_Bundle__c) with Name, Description, Tags multi-select, capacity/spots numeric field, and a category picklist
- Typical Apex method: `@AuraEnabled(cacheable=true) List<DiscoverCard> getCatalog(String category)` plus `@AuraEnabled void expressInterest(Id catalogItemId, Id contactId)`
- Placement options: Community, App home, Record page (Contact — "Recommended for you")
- Complexity: medium
- Don't use when: there are fewer than ~5 catalog items — a list reads better at low cardinality
- Example name: "Explore Ministry Opportunities"
- Industry framings:
  - Nonprofit/Church: **Explore Ministry Opportunities** — items: Rock Kidz, Worship Team, Youth, Hospitality; tags: Children, Music, Mentoring; CTA: "I'm Interested"
  - Higher Ed: **Explore Programs** — items: degree majors / certificates / clubs; tags: STEM, Arts, Service; CTA: "Request Info"
  - HR/Talent Marketplace: **Explore Stretch Assignments** — items: cross-functional projects; tags: Strategy, Tech, Coaching; CTA: "Apply"

### Story / Testimony Cards

- One-liner: A small set of "before / after" or "challenge / outcome" cards, each with a member photo and a pulled quote.
- Best for personas: prospective customer, prospective member, donor, executive sponsor
- Visual essence: 2–4 cards in a grid; each card has a small circular member photo, a name + role line, a "Before" mini-block in muted ink, an arrow or visual transition, an "After" mini-block in brand color, and a pulled quote in italic with quotation marks; an optional "Read full story" link.
- Min data shape: a Story__c / Testimony__c custom object with Title, Before, After, Quote, Author Contact, Photo URL
- Typical Apex method: `@AuraEnabled(cacheable=true) List<StoryCard> getFeaturedStories(Integer limitN)`
- Placement options: Community, App home, Record page (Account — "their journey")
- Complexity: medium
- Don't use when: there are no real stories or the "after" outcome is subjective — invented testimonials degrade trust faster than they build it
- Example name: "Member Stories"
- Industry framings:
  - Nonprofit/Church: **Faith Stories** — Before/After framing of life events
  - Banking/Wealth: **Client Journeys** — Challenge/Milestone framing for goals (debt-free, first home)
  - Healthcare: **Patient Outcomes** — Diagnosis/Recovery framing with provider attribution

### Avatar Roster Grid

- One-liner: A grid of member/team avatar cards showing who's on a team or in a group, with role and availability chips.
- Best for personas: ministry leader, team lead, account team manager, project manager
- Visual essence: 4–8 cards in a responsive grid; each card has a circular avatar (with availability dot — green/amber/gray on the corner), name, role line, 1–2 skill/role chips, and a small action button ("Message" / "Schedule"); the grid header shows team name + total roster count.
- Min data shape: a junction object linking Contacts to a parent (Team_Member__c, Care_Group_Member__c, Opportunity_Contact_Role) with role and an activity/availability indicator
- Typical Apex method: `@AuraEnabled(cacheable=true) List<RosterMember> getTeamRoster(Id parentId)`
- Placement options: Record page (Team__c, Care_Group__c, Account)
- Complexity: simple
- Don't use when: the team is over ~15 people — pagination or a list view is more practical
- Example name: "Team Roster"
- Industry framings:
  - Nonprofit/Church: **Care Group Members**
  - Sales/CS: **Account Team**
  - Healthcare: **Care Team**

### Milestone Celebration Banner

- One-liner: An animated full-width banner that fires when a record crosses a meaningful threshold ("100 sessions completed!", "$10K raised").
- Best for personas: front-line rep, account manager, member-services rep, individual contributor
- Visual essence: gradient banner with a celebration icon (confetti / trophy / star); large headline number; one-line context ("Sarah just hit 100 lifetime orders"); optional small CTA ("Send a thank-you"); fades in with a subtle scale and stays pinned for the session.
- Min data shape: any record with a numeric metric and a configured threshold list (Contact.Lifetime_Orders__c crossing 50/100/250, Account.Total_Donations__c crossing $1K/$10K/$100K)
- Typical Apex method: `@AuraEnabled(cacheable=true) MilestoneEvent getMilestone(Id recordId)`
- Placement options: Record page (any), Utility bar
- Complexity: simple
- Don't use when: thresholds are arbitrary or fire too often — diluted moments stop reading as moments
- Example name: "Milestone Reached"
- Industry framings:
  - Nonprofit: **Donor Milestone** — "Lifetime giving crossed $10K"
  - Retail/F&B: **Loyalty Milestone** — "100 lifetime orders"
  - Healthcare/Wellness: **Care Milestone** — "30 days streak"

### Match-Making Recommendation Card

- One-liner: A single hero card recommending the "best fit" for the current record, with reason badges explaining why.
- Best for personas: front-line rep, member-services rep, prospective volunteer/student/customer
- Visual essence: prominent card with a thumbnail/illustration on the left; title + subtitle; a row of 3–4 small reason badges (e.g., "Schedule fits", "Skills match", "Same campus"); confidence ring or % at the corner; primary CTA to commit + a "Show me another" link.
- Min data shape: any record + a recommendation source (Apex scoring, Einstein NBA, or a curated mapping) returning one ranked candidate from a catalog
- Typical Apex method: `@AuraEnabled(cacheable=true) MatchCard getBestMatch(Id contextId, String catalogObject)`
- Placement options: Record page (Contact, Lead, custom), Community
- Complexity: medium
- Don't use when: there's no real ranking signal — a generic "you might like" feels lazier than no recommendation at all
- Example name: "Best Fit for You"
- Industry framings:
  - Nonprofit/Church: **Recommended Care Group** — reasons: location, life stage, schedule
  - Higher Ed: **Recommended Course** — reasons: prereqs done, schedule fit, advisor pick
  - Retail/F&B: **Drink of the Day for You** — reasons: matches your sweet tooth, similar to your last 3, on promo today

### Top-Contributors Leaderboard

- One-liner: A ranked list of top members/reps for a metric, with avatars, contribution amount, and trend arrows.
- Best for personas: ops manager, ministry leader, sales manager, marketing leader
- Visual essence: vertical list of 5–10 rows; rank number (1–10) on the left; circular avatar; name + role; metric value (right-aligned, monospace); a small up/down/flat arrow indicating week-over-week change; rows 1–3 carry a subtle gold/silver/bronze tint.
- Min data shape: any aggregable per-Contact/User metric (lifetime orders, hours volunteered, deals closed, sessions led)
- Typical Apex method: `@AuraEnabled(cacheable=true) List<LeaderRow> getLeaderboard(String metricKey, Integer topN)`
- Placement options: App home, Community
- Complexity: simple
- Don't use when: the culture is sensitive to public ranking, or metric volatility is too high (rankings will whiplash)
- Example name: "Top Contributors"
- Industry framings:
  - Nonprofit/Church: **Top Volunteers This Month**
  - Sales: **Top Closers**
  - F&B/Loyalty: **Top Members by Lifetime Orders**

---
