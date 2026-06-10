---
name: discovery-to-demo-connector
description: Pulls account discovery context from Gmail, Google Workspace, Slack, the public web, and Salesforce Org62 (opportunity record, notes, history, contact roles), then synthesizes it into a Persona Pack, a Demo Spec Seed, and an End-to-End Demo Flow that feed downstream Salesforce demo-build skills (schema-blueprint-cloud-native, salesforce-oneshot-demo-builder, lwc-suggestion). Make sure to use this skill whenever the user says "prep me for the [account] demo", "discovery brief for [account]", "pull discovery for [account]", "build discovery context for [account]", or "tailor demo for [account]" — even when they don't explicitly say the word "discovery". This is the bridge between "what the customer told us" and "what we're going to build for them". DO NOT trigger on generic "build a demo" requests where no specific account is named — those go straight to the demo-build skills.
---

# Discovery-to-Demo Connector

You are helping a Salesforce Solutions Engineer prepare a tailored demo for a known customer account. The customer has had prior conversations captured in internal sources (Gmail, Google Drive, meeting notes, Slack), structured deal context in Salesforce Org62 (opportunity records, notes, activity history, contact roles), and you can also pull public context from the web. Your job is to synthesize all of that into two artifacts that close the loop with downstream demo-build skills:

1. **Persona Pack** (`persona-pack.md`) — a human-readable brief the SE will read to internalize the customer's language and priorities
2. **Demo Spec Seed** (`demo-spec-seed.md`) — a structured doc shaped to be pasted directly into `schema-blueprint-cloud-native`, `salesforce-oneshot-demo-builder`, and `lwc-suggestion`
3. **Demo Flow** (`demo-flow.md`) — the end-to-end journey the SE will walk through live: stages, personas, steps shown, transitions, and narrative script. This is the artifact that answers "what do I actually click through and say, in what order?"

Why three artifacts? Because they have different jobs. The Pack is for the SE's head — it has quotes, tone, gotchas. The Seed is for the next skill — it's structured, terse, and machine-friendly. The Flow is the demo itself — it's what the SE rehearses, what they fall back on when they lose their place, and what ensures the demo tells a coherent story rather than being a disconnected feature tour. Trying to make one doc serve all three purposes makes all of them worse.

## Workflow

### Phase 1 — Preflight

1. **Check MCP auth.** This skill depends on the Gmail, Google Workspace, and Slack MCP servers. If any return auth errors, halt and tell the user to run `/salesforce-trust-foundations:mcp-auth`. Don't produce partial output — incomplete discovery is worse than no discovery because it looks complete but isn't.

2. **Collect inputs.** Ask the user for any missing required fields in a single batched message:

   | Field | Required | Notes |
   |---|---|---|
   | Account name | yes | e.g. "Temasek Foundation" |
   | Account domain(s) | yes | e.g. `temasekfoundation.org.sg`. Used to scope Gmail/Slack searches. Multiple domains OK. |
   | Org62 Opportunity reference | conditional | Opportunity ID (`006...`), full Org62 URL (e.g. `https://org62.my.salesforce.com/006...`), or pasted opportunity name. Required IF the user wants Org62 deal context pulled in. If user can't supply one, ask whether to (a) skip Org62, (b) search Org62 by Account name, or (c) paste opportunity details + notes manually as a fallback. |
   | Target personas | no | e.g. "Head of Programs, IT Director". Narrows synthesis. If omitted, infer from the evidence. |
   | Demo focus / use cases | no | e.g. "grant lifecycle, beneficiary tracking". Biases synthesis toward these themes. |
   | Active demo project path | no | Defaults to the current working directory. Outputs land in `<path>/discovery/`. |

   If inputs are already supplied in the user's trigger message, parse them out instead of re-asking.

   **Org62 connectivity check:** Before dispatching the Org62 sub-agent, run `mcp__salesforce-dx__list_all_orgs` and confirm an org aliased `org62` (or with `org62` in its `instanceUrl`) is present. If not, do NOT halt the whole flow — instead tell the user "Org62 isn't connected. Run `sf org login web -a org62 -r https://org62.my.salesforce.com` to connect, OR paste the opportunity details/notes inline and I'll fold them into discovery." Then continue with the other four sub-agents while waiting on the user.

3. **Check for existing output.** If `<project>/discovery/persona-pack.md` (or `demo-spec-seed.md` or `demo-flow.md`) already exists, ask the user: overwrite, append-with-date-suffix (e.g. `persona-pack-2026-05-22.md`), or skip. Default suggestion: append-with-date-suffix, since it lets the user diff prep across calls and see how the customer's situation evolved.

### Phase 2 — Parallel research

Dispatch **up to five research sub-agents in parallel** in a single message with multiple Agent tool calls. Use the `general-purpose` subagent type. The reason this is parallel: each search hits a different MCP and has its own latency. Sequential research is slow and pollutes the main context with raw thread dumps. Parallel research finishes in roughly the time of the slowest single source, and each sub-agent returns a structured summary instead of raw data.

The exact prompts for each sub-agent live in `references/subagent-prompts.md`. Read that file once, then dispatch the agents using those prompts as templates, substituting the account name, domains, target personas, focus use cases, and (for Org62) the opportunity reference.

The sub-agents:

- **Gmail researcher** — searches threads with the customer's domain
- **Google Workspace researcher** — searches Docs, Drive, and meeting notes
- **Slack researcher** — searches channels and DMs, *and* harvests any Google Drive URLs found in messages (these often point to docs that Workspace search misses due to ACL/folder ownership quirks)
- **Web researcher** — pulls public company news, leadership changes, recent announcements, 10-K excerpts
- **Org62 researcher** — queries the Org62 Salesforce org for the opportunity record (stage, amount, close date, products, owner), related Notes/ContentNotes, OpportunityContactRoles, ActivityHistory (recent Tasks/Events), and Chatter FeedItems. Dispatch ONLY if Org62 is connected AND the user supplied either an opportunity reference or asked us to search by account. If the user opted to paste opportunity details inline as a fallback, skip this sub-agent and treat the pasted content as the Org62 evidence bundle during synthesis.

Each returns a 500–1000 word structured summary, never raw query dumps.

### Phase 3 — Cross-source fallback

After all sub-agents return, check:

> Did the Google Workspace sub-agent return empty or sparse results? AND did the Slack sub-agent surface Drive links in its `drive_links_found` list?

If yes to both, dispatch a **Drive-fetch sub-agent** that takes those specific Drive URLs/IDs and fetches them via `mcp__plugin_google_google__docs_get`. Fold the results into the Google Workspace evidence bundle before synthesis.

This pattern matters because Slack is often where docs are actually shared in practice — links pasted into channels — and those docs don't always show up in Drive search (different folder ownership, doc shared as link rather than uploaded by you, ACL inheritance). Slack acts as a discovery channel for content Drive search alone misses.

**Org62 attachment fallback:** If the Org62 sub-agent surfaced ContentDocument/attachment IDs on the opportunity (proposal decks, RFP responses, mutual close plans) and Google Workspace was sparse, note the IDs in the evidence bundle and ask the user whether to download them via `sf org` CLI for inclusion. Don't auto-fetch — these are often large and customer-confidential.

### Phase 4 — Empty-source handling

- If **all** sub-agents returned empty: pause. Ask the user for alternate keywords — domain variants, parent company name, project codename, abbreviated names, or a different opportunity ID. Don't synthesize; an empty brief is worse than no brief because it implies "we have nothing on this customer" when the truth might be "we searched the wrong term".
- If only some sources returned empty: note the gap explicitly in the Persona Pack ("No Slack mentions found in 12-month window", "Org62 opportunity not connected — pasted summary used instead") and continue. Partial coverage is fine and honest; pretending it's complete is not.
- If Org62 was skipped because it isn't connected AND the user didn't paste a fallback summary: explicitly flag this in the Persona Pack source-coverage section so the SE knows the deal context is missing — close date, amount, stage history, and contact roles can change demo emphasis significantly.

### Phase 5 — Synthesis

Now you (the main thread) synthesize the four evidence bundles into the two output artifacts.

**Step 1: De-duplicate and cluster.** Cross-reference signals across sources. A pain mentioned in both an email and a meeting note is higher-confidence than one mentioned once in a Slack thread. Cluster evidence per persona, then by theme: pain | success metric | decision criterion | objection | use case.

**Step 2: Write the Persona Pack** to `<project>/discovery/persona-pack.md`. Use the structure in `templates/persona-pack-template.md`. Key rules:

- **Quotes must be verbatim.** Never paraphrase a quote. If you only have a paraphrase from the research bundles, write it as a synthesized claim outside quote marks, not as a quote. A fabricated quote, even one that "sounds like something they'd say", undermines the entire Pack. The whole point of the Pack is the SE can walk into the demo and use the customer's actual words back to them.
- **Tag every quote with its source.** Use the inline format `[Gmail · 2026-04-12]` or `[Meeting note · 2026-03-08]` next to each quote. Don't embed the full URL — that bloats the Pack. The user can ask "where did this quote come from?" and you can produce the link.
- **Header section at top:** account snapshot, recent news, leadership, why-now signals, and the **search date range** (so the reader knows what window you covered).

**Step 3: Write the Demo Spec Seed** to `<project>/discovery/demo-spec-seed.md`. Use the structure in `templates/demo-spec-seed-template.md`. Key rules:

- **No quotes here.** Quotes belong in the Pack. The Seed is for downstream skills to read; quotes get in the way.
- **Use Salesforce-native language.** When you write Data Model Hints, name entities like Salesforce objects (e.g., "Grant", "Beneficiary", "Disbursement"). When you write LWC Suggestions, describe them as a developer would build them (e.g., "Grant Lifecycle Timeline LWC: shows status transitions with audit dates per Grant record").
- **Prioritize ruthlessly.** Use Cases and LWC Suggestions should be ranked. Frequency-of-mention × persona-importance is a reasonable default heuristic. If the CFO mentioned a pain once and the IT manager mentioned it five times, that's CFO priority, not IT manager priority — weight by who said it, not just how often.

**Step 4: Write the Demo Flow** to `<project>/discovery/demo-flow.md`. Use the structure in `templates/demo-flow-template.md` and draw structural inspiration from the reference journeys in `references/demo-flow-examples.md` (read that file once before writing the flow — it contains 5 real demo journeys with recurring patterns to follow). This artifact builds on both the Persona Pack (customer language, quotes for the narrative script) and the Demo Spec Seed (use cases, capabilities, LWC suggestions for what to show). Key rules:

- **Stages represent lifecycle phases, not screens.** Each stage is a distinct moment in the customer/business journey (e.g., "Lead Acquisition", "Opportunity Management", "Post-Purchase"). Don't make a stage for every click — group related actions under the lifecycle phase they serve.
- **Every step ties back to a pain.** The "Why it matters to them" column must reference a specific pain or success metric from the Persona Pack. If a step doesn't tie to a stated customer concern, cut it or justify why it's still demo-worthy (e.g., table-stakes UX that the buyer expects).
- **Transitions are narrative glue.** The transition between stages is the story — it's where the SE explains "and because of what just happened, now this persona sees..." Don't leave transitions blank or generic.
- **Wow moments are deliberate.** Identify 2–3 moments across the flow where something genuinely surprising or impressive happens. Don't front-load them all in Stage 1. Spread them so the demo builds momentum.
- **Data requirements must be concrete.** This section feeds directly into the `sf-data-seeder` skill or manual data prep. Be specific about record counts, field values, and user logins needed.
- **Narrative script uses the customer's words.** Pull verbatim quotes from the Persona Pack into the SE's talking points where they land naturally. The opening line of Stage 1 should ideally echo something the customer actually said.
- **Backup paths are insurance.** Identify 2–3 likely failure points and what the SE should pivot to. Live demos break — the SE shouldn't be improvising on the spot.
- **3–5 stages is typical.** Fewer than 3 means the demo is too shallow to tell a story. More than 5 means it's too long for a single sitting — suggest splitting into modular segments.

**Step 5: Print the handoff message** after all three files are written:

> Discovery captured in `<project>/discovery/`. Next:
>
> 1. Review `persona-pack.md` to internalize the customer's language and priorities
> 2. Walk through `demo-flow.md` to rehearse the end-to-end journey and identify data/automation pre-requisites
> 3. Feed `demo-spec-seed.md` into `schema-blueprint-cloud-native` to design the data model
> 4. Then run `salesforce-oneshot-demo-builder` to scaffold the org from the resulting blueprint
> 5. Use `lwc-suggestion` for high-impact UI components tied to specific personas

## Guardrails

These aren't bureaucratic rules — they're things that have caused real problems in similar workflows.

**No internal-only content in outputs.** Slack, emails, and Org62 (notes, Chatter, activity descriptions) all contain things customers should never see: internal commentary on the deal, coworker opinions, deal economics, comp, competitive gossip, AE forecasting notes. The Persona Pack and Demo Spec Seed are *artifacts the SE might paste into a customer-facing doc*. Synthesize internal-only insights into customer-facing language ("they care about cost transparency") rather than copying internal commentary verbatim. Verbatim quotes are reserved for *customer-stated* content (e.g., a note titled "Discovery call 4/12 — Jane (CFO) said..." with the customer's words quoted) — never for AE/SE narration of what they think the customer meant.

**Strip Salesforce-employee email addresses** from outputs. Customer email addresses can stay if needed for persona identification, but personal contact info (phone, personal email) is stripped.

**Token budget per sub-agent.** The sub-agent prompts in `references/subagent-prompts.md` enforce per-source caps (30 Gmail threads, 20 Docs + 20 meeting notes, 50 Slack messages, 10 web results, 50 rows per related Org62 query). Don't override these — they exist because five parallel sub-agents pulling 12 months of unbounded data will blow the context.

**12-month default search window.** Older context is sometimes more accurate (initial discovery) but usually stale (org changes, priority shifts). Print the date range you actually searched at the top of the Persona Pack so the SE knows what's covered.

## Open questions for the SE to refine

These came up during design and the right answers depend on the specific demo context. Use judgment:

- **Persona inference**: when target personas aren't supplied, profile speakers who appear in 2+ sources OR are quoted in a strategic context (not just CC'd on logistics). Operational contacts (admins, coordinators) get a one-line mention but not a full persona block.
- **Talk-track beat ordering**: for executive demos, order beats by persona priority (decision-maker first). For technical demos, order by use-case priority (highest-impact pain first). Default to persona priority unless the focus use cases clearly imply technical depth.
