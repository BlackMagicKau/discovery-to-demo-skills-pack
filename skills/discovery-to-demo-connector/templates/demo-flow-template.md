# {{ACCOUNT_NAME}} — End-to-End Demo Flow

**Generated:** {{DATE}}
**Builds on:** `persona-pack.md`, `demo-spec-seed.md`
**Demo type:** {{Executive | Technical | Hybrid}} · {{Estimated duration: e.g., "25 min + 5 min Q&A"}}

---

## Flow Summary

{{One paragraph: the narrative arc of the demo — who the customer is in the story, what journey they go through, what transformation they experience from stage 1 to the final stage. This is the "plot" the SE will tell.}}

**Active personas in this demo:**
- {{Persona role}} — appears in stages {{N, N, N}}
- {{Persona role}} — appears in stages {{N, N}}

---

## Stage 1: {{STAGE_NAME}}

**Theme:** {{What this stage represents in the customer/business journey — e.g., "Lead enters the funnel", "Customer raises a service issue", "Partner onboards"}}

**Persona in the driver's seat:** {{Who is acting or being shown at this point}}

### Steps shown

| # | What we show | How we show it | Why it matters to them |
|---|---|---|---|
| 1.1 | {{Action or outcome visible on screen}} | {{Salesforce feature/component: e.g., "Screen Flow on Community portal", "Agentforce chat widget", "Marketing Cloud Journey trigger"}} | {{Ties to a specific pain or success metric from persona-pack}} |
| 1.2 | {{...}} | {{...}} | {{...}} |
| 1.3 | {{...}} | {{...}} | {{...}} |

**Transition to next stage:** {{What event or action moves the story forward — e.g., "Lead is qualified and routed to sales", "Case is escalated to Tier 2"}}

---

## Stage 2: {{STAGE_NAME}}

**Theme:** {{...}}

**Persona in the driver's seat:** {{...}}

### Steps shown

| # | What we show | How we show it | Why it matters to them |
|---|---|---|---|
| 2.1 | {{...}} | {{...}} | {{...}} |
| 2.2 | {{...}} | {{...}} | {{...}} |
| 2.3 | {{...}} | {{...}} | {{...}} |

**Transition to next stage:** {{...}}

---

## Stage 3: {{STAGE_NAME}}

**Theme:** {{...}}

**Persona in the driver's seat:** {{...}}

### Steps shown

| # | What we show | How we show it | Why it matters to them |
|---|---|---|---|
| 3.1 | {{...}} | {{...}} | {{...}} |
| 3.2 | {{...}} | {{...}} | {{...}} |
| 3.3 | {{...}} | {{...}} | {{...}} |

**Transition to next stage:** {{... or "Demo culmination — wrap with outcome summary"}}

---

{{Add more stages as needed. Typical demos have 3–5 stages. Each stage should represent a distinct phase in the customer/business lifecycle, not just a screen change.}}

---

## Wow Moments

Key beats where the demo should produce a visible reaction. Time these carefully — don't front-load all the wow.

| Stage | Moment | Expected reaction |
|---|---|---|
| {{N}} | {{What happens}} | {{Why it lands — e.g., "they've never seen their data unified like this", "eliminates the manual step Jane complained about"}} |
| {{N}} | {{...}} | {{...}} |

---

## Data Requirements for This Flow

What needs to exist in the demo org for this flow to work end-to-end:

- **Records needed:** {{e.g., "3 Leads at different stages", "1 open Case with escalation history", "2 Partner accounts with portal users"}}
- **Automation pre-requisites:** {{e.g., "Assignment rule routing leads to the right queue", "Approval process on Disbursement"}}
- **User/persona logins:** {{e.g., "Community portal user for the partner persona", "Service agent user for the support persona"}}

---

## Narrative Script (SE talking points per stage)

### Stage 1 opener
> "{{Opening line that uses the customer's own language from persona-pack to set context — e.g., 'You mentioned that by the time your team sees a lead, they've already gone cold. Let me show you what that looks like when it doesn't have to be that way.'}}"

### Stage 2 bridge
> "{{Transition line — e.g., 'Now that the lead is qualified, watch what happens on the sales side — no handoff email, no context lost.'}}"

### Stage 3 bridge
> "{{...}}"

### Closing line
> "{{Tie back to the top pain or success metric — e.g., 'That's the full cycle — from first touch to closed deal — and your team never left the platform.'}}"

---

## Backup Paths

If something breaks mid-demo or a persona-specific question pulls the demo off-script:

| If this happens | Pivot to |
|---|---|
| {{e.g., "Automation doesn't fire live"}} | {{e.g., "Show the completed record with the result already populated — 'here's what it looks like once it runs'"}} |
| {{e.g., "They ask about reporting mid-flow"}} | {{e.g., "Jump to the dashboard LWC — it's self-contained and doesn't depend on prior stages"}} |
