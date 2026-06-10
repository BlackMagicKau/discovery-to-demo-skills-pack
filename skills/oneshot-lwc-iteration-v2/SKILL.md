---
name: oneshot-lwc-iteration-v2
description: This skill implements a rapid iteration workflow for building and deploying Lightning Web Components (LWCs) in Salesforce. Enhanced with impeccable design philosophy — every LWC is built with intentional typography, OKLCH color, spatial rhythm, motion, and a distinctive visual identity derived from design context. It emphasizes building interactive dashboards directly in code without creating markdown documentation, and includes best practices for Apex controllers, LWC development, deployment, and data seeding.
---

# LWC Iteration & Demo Enhancement Workflow



## Core Principle: BUILD, DON'T DOCUMENT

**CRITICAL:**
- **NEVER** create markdown guides, README files, or instructions
- **DO** create working LWC components and deploy them
- **DO** build interactive, clickable dashboards
- **DO** execute everything automatically

## Phase 0: Resolve Design Context

Before building anything, resolve the design context for this component:

1. **Read `.impeccable.md`** at the demo root directory (same level as `force-app/`). If it exists, it contains:
   - **Users** — who uses this, in what context
   - **Brand Personality** — 3-word voice, emotional goals
   - **Aesthetic Direction** — visual tone, theme preference, references
   - **Design Principles** — 3-5 guiding rules for all design decisions

2. **Read the handoff prompt** — if the user pasted a handoff from `lwc-suggestion`, it includes a `Design direction:` field with format: `<tone> — <theme> — <differentiator>`. This is the specific creative intent for THIS component.

3. **Combine context**: The `.impeccable.md` gives you the project-wide aesthetic. The design direction gives you the component-specific intent. Together they tell you:
   - Light or dark theme?
   - What's the dominant spatial treatment?
   - What makes THIS component visually distinctive?
   - What's the emotional register? (calm, dense, dramatic, warm, etc.)

4. **If neither exists**, use these defaults based on component type:
   - Record page component → light theme, compact, inherit Lightning styling
   - App home dashboard → can be dark or light based on data density; prefer dark for monitoring/command-center patterns, light for executive summaries
   - Utility bar → dark theme, minimal, dense
   - Community/Experience → light theme, warm, generous spacing

**The design context shapes the CSS token values you set.** A "dense and operational — dark theme" direction means you override the default tokens with dark variants and use tighter spacing. A "warm and celebratory — light theme" direction means warm-hued neutrals and generous padding. Do NOT ignore the design direction and default to generic white cards.

## Phase 1: Skip Brainstorming - Execute Directly

When user requests dashboards or components:
1. **DO NOT** propose ideas and wait for approval
2. **DO** immediately create the components based on schema blueprint
3. **DO** build standard dashboard set (5-7 dashboards)
4. **DO** deploy everything automatically

**Standard Dashboard Suite** (create these by default):
- Pipeline Dashboard
- Sales Performance Dashboard
- Consumption/Growth Dashboard
- Attrition/Risk Dashboard
- Data Quality/Clean Your Room Dashboard
- Leaderboard Dashboard (if spiff/gamification exists)
- Hero Account Dashboard (filtered to main account)

## Phase 2: Component Development Pattern

### Step 1: Apex Controller Creation
1. Create Apex controller with `@AuraEnabled(cacheable=true)` methods
2. Use aggregate queries for metrics (COUNT, SUM, AVG, MAX)
3. Return wrapper classes with `@AuraEnabled` properties
4. Include account filtering parameter for hero account
5. Query related data (child records, parent lookups)
6. Deploy controller: `sf project deploy start --source-dir force-app/main/default/classes/[ControllerName]*`

### Step 2: LWC Component Files - All 4 Files
Create complete LWC bundle:

1. **HTML Template:**
   ```html
   - lightning-card with title and icon
   - Input field for account filtering (value={accountFilter} onchange={handleFilterChange})
   - Loading spinner: <template if:true={isLoading}>
   - Metric cards in slds-grid (4-6 metrics)
   - for:each lists with onclick={handleClick} data-id={item.recordId}
   - All rows clickable to drill down to records
   ```

2. **JavaScript Controller:**
   ```javascript
   - Import: LightningElement, track, wire, NavigationMixin
   - Import Apex method
   - @track accountFilter = '';
   - @track isLoading = false;
   - handleFilterChange(event) - triggers data reload
   - loadData() - calls Apex with filter
   - getters for formatted values (currency, percentages)
   - handleClick(event) - uses NavigationMixin to navigate
   ```

3. **CSS Styling — Impeccable Design Execution:**

   Before writing the `.css` file, resolve design context:
   1. **Check for `.impeccable.md`** at the demo root (e.g., `<demo-dir>/.impeccable.md`). If present, read its Design Context section for brand personality, aesthetic direction, and principles.
   2. **Check for a design direction** in the handoff prompt (format: `Design direction: <tone> — <theme> — <differentiator>`). If present, this is the specific intent for this component.
   3. **If neither exists**, derive a reasonable direction from the component's function and audience (see defaults below).

   **LWC CSS Architecture (always apply):**

   ```css
   /* === Design Token Layer === */
   :host {
     /* Color — OKLCH for perceptual uniformity */
     --lwc-bg: oklch(0.97 0.006 260);
     --lwc-surface: oklch(1.0 0.0 0);
     --lwc-surface-raised: oklch(0.99 0.005 260);
     --lwc-border: oklch(0.88 0.012 260);
     --lwc-border-subtle: oklch(0.92 0.008 260);
     --lwc-ink: oklch(0.18 0.02 260);
     --lwc-ink-secondary: oklch(0.38 0.025 260);
     --lwc-ink-muted: oklch(0.55 0.02 260);
     --lwc-accent: oklch(0.52 0.18 265);
     --lwc-accent-surface: oklch(0.95 0.04 265);
     --lwc-good: oklch(0.55 0.15 155);
     --lwc-good-surface: oklch(0.94 0.04 155);
     --lwc-warn: oklch(0.58 0.14 70);
     --lwc-warn-surface: oklch(0.95 0.04 70);
     --lwc-bad: oklch(0.5 0.16 25);
     --lwc-bad-surface: oklch(0.94 0.04 25);

     /* Spacing — 4pt scale, semantic names */
     --lwc-space-xs: 4px;
     --lwc-space-sm: 8px;
     --lwc-space-md: 16px;
     --lwc-space-lg: 24px;
     --lwc-space-xl: 32px;
     --lwc-space-2xl: 48px;

     /* Typography — system stack optimized for Salesforce Lightning */
     --lwc-font-display: system-ui, -apple-system, BlinkMacSystemFont, sans-serif;
     --lwc-font-mono: ui-monospace, SFMono-Regular, Menlo, monospace;

     /* Radius */
     --lwc-radius-sm: 6px;
     --lwc-radius-md: 10px;
     --lwc-radius-lg: 14px;

     /* Shadow — tinted toward brand hue */
     --lwc-shadow-sm: 0 1px 2px oklch(0.18 0.02 260 / 0.04);
     --lwc-shadow-md: 0 4px 12px oklch(0.18 0.02 260 / 0.06), 0 1px 3px oklch(0.18 0.02 260 / 0.04);

     /* Motion */
     --lwc-ease-out: cubic-bezier(0.16, 1, 0.3, 1);
     --lwc-duration-fast: 0.15s;
     --lwc-duration-normal: 0.3s;
   }

   /* Dark theme variant — set via .theme-dark on :host or container */
   :host(.theme-dark) {
     --lwc-bg: oklch(0.15 0.015 260);
     --lwc-surface: oklch(0.2 0.02 260);
     --lwc-surface-raised: oklch(0.24 0.02 260);
     --lwc-border: oklch(0.32 0.02 260);
     --lwc-border-subtle: oklch(0.28 0.015 260);
     --lwc-ink: oklch(0.92 0.01 260);
     --lwc-ink-secondary: oklch(0.75 0.015 260);
     --lwc-ink-muted: oklch(0.58 0.015 260);
     --lwc-shadow-sm: 0 1px 2px oklch(0.0 0 0 / 0.2);
     --lwc-shadow-md: 0 4px 12px oklch(0.0 0 0 / 0.3);
   }
   ```

   **Typography rules (always apply):**
   - Use a modular scale with at least 1.25 ratio between heading levels
   - Headings: `var(--lwc-font-display)`, weight 600–700, negative letter-spacing (-0.01 to -0.02em)
   - Body: `var(--lwc-font-display)`, weight 400, line-height 1.5
   - Data values/numbers: `var(--lwc-font-mono)`, weight 500–600 — monospace numerics align visually in columns
   - Labels: `var(--lwc-font-mono)`, uppercase, 0.05em letter-spacing, font-size 10.5–11px, `var(--lwc-ink-muted)`
   - Never use more than 3 font sizes per component. Vary hierarchy through weight and color, not just size.
   - Cap line length at ~65ch for any descriptive text

   **Color rules (always apply):**
   - Use OKLCH exclusively in the `.css` file. Never use hex or HSL.
   - Tint neutrals toward the component's accent hue (even 0.005 chroma creates coherence)
   - For dark themes: REDUCE chroma at extreme lightness values — high chroma on dark backgrounds looks garish
   - 60-30-10 rule: 60% neutral surface, 30% secondary text/borders, 10% accent. Accents work because they're rare.
   - Never use `#000` or `#fff`. Always tint slightly.
   - Never use the "AI color palette" (cyan-on-dark, purple-to-blue gradients, neon accents on dark backgrounds)
   - Status colors: good=green (hue 155), warn=amber (hue 70), bad=red (hue 25). Render as surface tints on pills, not as text color on white.

   **Spatial rules (always apply):**
   - Use `gap` instead of margins for sibling spacing
   - Vary spacing for hierarchy — more space above section headings than between list items
   - Use CSS Grid for metrics/tiles: `grid-template-columns: repeat(auto-fit, minmax(200px, 1fr))`
   - Container maximum: limit component content width where appropriate (don't let data sprawl to 100vw)
   - Pad asymmetrically when the design direction calls for it — left-aligned content with more space above than below reads as intentional

   **Motion rules (always apply):**
   - Use `transform` and `opacity` only — never animate layout properties (width, height, padding, margin)
   - Use exponential easing: `var(--lwc-ease-out)` for entries, `ease-in` for exits
   - Stagger sibling entrances by 0.03–0.05s per item for lists/grids
   - Add `@media (prefers-reduced-motion: reduce)` that disables all animation
   - Focus on one high-impact moment per component (page entrance OR state change), not micro-interactions everywhere
   - Never use bounce or elastic easing

   **Absolute bans (from impeccable):**
   - **No `border-left` or `border-right` > 1px as accent stripes** on cards, rows, callouts, or alerts. Use background tints, full borders, or leading icons instead.
   - **No gradient text** (`background-clip: text` + gradient). Use solid color for text.
   - No glassmorphism (blur effects, glass cards, glow borders) unless explicitly requested
   - No generic drop shadows on rounded rectangles (the "every AI app" look). Use tinted shadows or none.
   - No identical card grids with the same layout repeated 5+ times. Vary composition.
   - No large icons with rounded corners above every heading

   **Theme selection (derive from context):**
   - Banking ops dashboard (RM daily use) → dark theme (used in offices, dense data)
   - Executive summary / board-facing → light theme (presented in meetings, projected)
   - Customer-facing community page → light theme (browsed on phones, varied lighting)
   - Real-time monitoring / command center → dark theme (wall-mounted, always-on)
   - Record page sidebar panel → inherit from Lightning (use Salesforce's --lwc-colorBackground* tokens as fallback)

   **Adapting tokens to `.impeccable.md`:**
   If `.impeccable.md` exists and specifies brand colors, adapt the `--lwc-accent` hue to match. Example: if the brand hue is warm red (25°), shift accent from 265 to 25, and tint neutrals toward that same hue. Keep the OKLCH structure — just rotate the hue channel.

   **Example `.css` for a dark-theme metrics component:**
   ```css
   :host {
     --lwc-bg: oklch(0.13 0.015 260);
     --lwc-surface: oklch(0.18 0.02 260);
     --lwc-accent: oklch(0.65 0.18 70);
     display: block;
     font-family: var(--lwc-font-display);
     color: var(--lwc-ink);
     background: var(--lwc-bg);
     padding: var(--lwc-space-lg);
     border-radius: var(--lwc-radius-lg);
   }

   .metric-grid {
     display: grid;
     grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));
     gap: var(--lwc-space-md);
   }

   .metric-tile {
     background: var(--lwc-surface);
     border: 1px solid var(--lwc-border);
     border-radius: var(--lwc-radius-md);
     padding: var(--lwc-space-md);
   }

   .metric-label {
     font-family: var(--lwc-font-mono);
     font-size: 10.5px;
     text-transform: uppercase;
     letter-spacing: 0.05em;
     color: var(--lwc-ink-muted);
   }

   .metric-value {
     font-family: var(--lwc-font-mono);
     font-size: 1.6rem;
     font-weight: 700;
     letter-spacing: -0.02em;
     margin-top: 4px;
   }

   .metric-delta {
     font-family: var(--lwc-font-mono);
     font-size: 12px;
     margin-top: 2px;
   }
   .metric-delta--up { color: var(--lwc-good); }
   .metric-delta--down { color: var(--lwc-bad); }

   .row {
     display: flex;
     align-items: center;
     gap: var(--lwc-space-sm);
     padding: var(--lwc-space-sm) var(--lwc-space-md);
     border-bottom: 1px solid var(--lwc-border-subtle);
     cursor: pointer;
     transition: background var(--lwc-duration-fast) ease;
   }
   .row:last-child { border-bottom: none; }
   .row:hover { background: var(--lwc-surface-raised); }

   .pill {
     display: inline-flex;
     padding: 2px 9px;
     border-radius: 99px;
     font-family: var(--lwc-font-mono);
     font-size: 11px;
     font-weight: 500;
   }
   .pill--good { background: var(--lwc-good-surface); color: var(--lwc-good); }
   .pill--warn { background: var(--lwc-warn-surface); color: var(--lwc-warn); }
   .pill--bad { background: var(--lwc-bad-surface); color: var(--lwc-bad); }

   /* Staggered entrance */
   .metric-tile {
     opacity: 0;
     transform: translateY(8px);
     animation: tile-enter 0.35s var(--lwc-ease-out) forwards;
   }
   .metric-tile:nth-child(1) { animation-delay: 0.05s; }
   .metric-tile:nth-child(2) { animation-delay: 0.1s; }
   .metric-tile:nth-child(3) { animation-delay: 0.15s; }
   .metric-tile:nth-child(4) { animation-delay: 0.2s; }

   @keyframes tile-enter {
     to { opacity: 1; transform: translateY(0); }
   }

   @media (prefers-reduced-motion: reduce) {
     .metric-tile { opacity: 1; transform: none; animation: none; }
   }
   ```

4. **Metadata XML:**
   ```xml
   - apiVersion: 66.0
   - isExposed: true
   - targets: lightning__AppPage, lightning__HomePage, lightning__RecordPage
   ```

### Step 3: Deployment & Verification
1. Deploy Apex controller first
2. Deploy LWC bundle: `sf project deploy start --source-dir force-app/main/default/lwc/[componentName]`
3. **Verify deployment success** - check for errors
4. If deployment fails, fix and redeploy immediately
5. **DO NOT** create markdown files about the component

### Step 4: Hero Account Integration
**CRITICAL: Every dashboard must be filterable by hero account**

1. **Default Filter Value:**
   - Set accountFilter to hero account name by default
   - Example: `@track accountFilter = 'Verde';`
   - Allow user to change via input field

2. **Apex Method Signature:**
   ```apex
   @AuraEnabled(cacheable=true)
   public static MetricsWrapper getMetrics(String accountFilter) {
       String whereClause = 'WHERE ...';
       if (String.isNotBlank(accountFilter)) {
           whereClause += ' AND Account.Name LIKE \'%' +
                         String.escapeSingleQuotes(accountFilter) + '%\'';
       }
       // ... rest of query
   }
   ```

3. **Visual Indication:**
   - Show filter input prominently
   - Display filtered account name in dashboard subtitle
   - Show count of filtered records

## Phase 3: Interactive Features

### Clickable Navigation - CRITICAL
**Every dashboard row MUST be clickable**

1. **HTML Pattern:**
   ```html
   <div class="row" onclick={handleRecordClick} data-id={record.recordId}>
       <div>{record.name}</div>
       <div>{record.amount}</div>
   </div>
   ```

2. **JavaScript Pattern:**
   ```javascript
   import { NavigationMixin } from 'lightning/navigation';

   export default class MyDashboard extends NavigationMixin(LightningElement) {
       handleRecordClick(event) {
           const recordId = event.currentTarget.dataset.id;
           this[NavigationMixin.Navigate]({
               type: 'standard__recordPage',
               attributes: {
                   recordId: recordId,
                   actionName: 'view'
               }
           });
       }
   }
   ```

3. **CSS Hover States (use design tokens):**
   ```css
   .row {
       cursor: pointer;
       transition: background var(--lwc-duration-fast) ease;
       border-radius: var(--lwc-radius-sm);
   }
   .row:hover {
       background: var(--lwc-surface-raised);
   }
   .row:active {
       transform: scale(0.995);
   }
   ```

## Phase 4: Data & Supporting Components

### Generate Realistic Demo Data
If dashboards need more data:

1. **Write Apex Scripts:**
   - Delete existing test data carefully (WHERE clauses)
   - Create 50-100 records minimum
   - Populate ALL fields (no null values)
   - Use realistic names (real people, not "Test User")
   - Use realistic amounts (under $100K for opps, under $50K for spiffs)
   - **Read field metadata XML** to validate picklist values first
   - Distribute data to show dashboard metrics effectively

2. **Hero Account Data:**
   - Create 2-3x more data for hero account
   - Make hero account the best example
   - Include edge cases (at-risk, high-value, etc.)

3. **Execute Scripts:**
   ```bash
   sf apex run -f scripts/apex/seed_data.apex -o [orgAlias]
   ```

4. **Verify with Debug:**
   ```apex
   System.debug(':white_check_mark: Created ' + records.size() + ' records');
   System.debug('Hero Account: ' + heroAccount.Name);
   ```

### Create Supporting List Views
1. **Hero Account List Views:**
   - "[Hero] Contacts - Not Engaged (7 Days)"
   - "[Hero] Opportunities - Active Pipeline"
   - "[Hero] Consumption Records"

2. **Deployment:**
   ```bash
   sf project deploy start --source-dir force-app/main/default/objects/*/listViews
   ```

3. **Field API Names:**
   - Leads: `LEAD.COMPANY`, `LEAD.EMAIL`, `LEAD.PHONE`
   - Contacts: `FULL_NAME`, `ACCOUNT.NAME`, `CONTACT.TITLE`, `CONTACT.EMAIL`
   - Accounts: `ACCOUNT.NAME`, `ACCOUNT.TYPE`, `BILLING_CITY`
   - Use `CONTACT.LAST_UPDATE` for activity filters (not LAST_ACTIVITY)

## Phase 5: Quality Assurance

### Dashboard Checklist
Before completing:
- [ ] All 5-7 dashboards created as LWCs
- [ ] Apex controllers deployed successfully
- [ ] All LWC bundles deployed successfully
- [ ] Every row is clickable (NavigationMixin implemented)
- [ ] Account filter input field works
- [ ] Hero account shows in filtered results
- [ ] Metric cards display correct data
- [ ] Loading spinners work
- [ ] Hover states applied
- [ ] NO markdown files created

### Design Quality Checklist (Impeccable)
- [ ] CSS uses OKLCH color values (no hex, no HSL)
- [ ] Design tokens defined in `:host` block
- [ ] Typography uses monospace for data, display for headings (not one font for everything)
- [ ] No `border-left` accent stripes on cards or rows
- [ ] No gradient text
- [ ] Status colors use surface-tinted pills (not colored text on white)
- [ ] Spacing varies for hierarchy (not uniform padding everywhere)
- [ ] At least one staggered entrance animation on the primary list/grid
- [ ] `@media (prefers-reduced-motion: reduce)` included
- [ ] Dark/light theme matches the design direction (not defaulted to white)
- [ ] Shadows are tinted toward the component's hue (not generic gray)
- [ ] Component has a clear visual differentiator (not just "cards in a grid")

### Common Deployment Errors & Fixes

1. **"Cannot find LWC bundle"**
   - Fix: Ensure all 4 files exist (.html, .js, .css, .js-meta.xml)
   - Check metadata XML has correct apiVersion

2. **"Invalid label syntax"**
   - Fix: Use `label={variable}` not `label="{variable} text"`
   - Or use data attributes and render in JavaScript

3. **"Field API name not found"**
   - Fix: Check object field API names
   - Use CONTACT.LAST_UPDATE instead of CONTACT.LASTACTIVITYDATE

4. **LWC is empty**
   - Fix: Ensure HTML template has content (not just empty tags)
   - Must have at least one valid HTML element

## Anti-Patterns - NEVER DO

:x: **Don't create markdown guides**
- No "DASHBOARD_GUIDE.md"
- No "HOW_TO_USE.md"
- No "SETUP_INSTRUCTIONS.md"

:x: **Don't use standard dashboard metadata**
- No `.dashboard-meta.xml` files
- No `.report-meta.xml` dependencies
- Build LWCs instead

:x: **Don't build non-interactive dashboards**
- Every row must be clickable
- Must have account filtering
- Must load real data

:x: **Don't wait for approval**
- User wants you to build, not propose
- Execute immediately
- Deploy automatically

:x: **Don't use unrealistic data**
- No $10M spiff amounts
- No system users as sales reps
- Use real person names

## Best Practices - ALWAYS DO

:white_check_mark: **Build LWC dashboards immediately**
- Create Apex controller
- Create all 4 LWC files
- Deploy both

:white_check_mark: **Make everything clickable**
- Use NavigationMixin
- Add hover states
- Use data-id attributes

:white_check_mark: **Filter by hero account**
- Default to hero account
- Allow user to change
- Show in UI

:white_check_mark: **Use realistic data**
- Real names
- Realistic amounts
- Complete fields

:white_check_mark: **Deploy and verify**
- Check deployment success
- Fix errors immediately
- Test in org

:white_check_mark: **Execute, don't document**
- Build working code
- Deploy automatically
- No markdown files