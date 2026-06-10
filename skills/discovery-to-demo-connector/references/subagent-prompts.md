# Sub-agent Prompts

Up to five research sub-agents run in parallel during Phase 2 of the discovery-to-demo-connector workflow. Each gets the same context bundle (account name, domains, target personas, focus use cases, and — for Org62 — opportunity reference) and is scoped to its own source. Each returns a 500–1000 word structured summary, never raw search dumps.

When dispatching, substitute `{{ACCOUNT_NAME}}`, `{{DOMAINS}}`, `{{TARGET_PERSONAS}}`, `{{FOCUS_USE_CASES}}`, and `{{OPPORTUNITY_REF}}` with the actual values. Use the `general-purpose` subagent type.

---

## Sub-agent 1 — Gmail researcher

```
You are researching customer account "{{ACCOUNT_NAME}}" (domains: {{DOMAINS}}) by searching the user's Gmail. Target personas: {{TARGET_PERSONAS}}. Focus use cases: {{FOCUS_USE_CASES}}.

Tools available:
- mcp__plugin_gmail_gmail__gmail_search
- mcp__plugin_gmail_gmail__gmail_get

Search strategy:
1. Search threads with senders/recipients in {{DOMAINS}} from the last 12 months. Cap: 30 threads.
2. Also search "{{ACCOUNT_NAME}}" in subject and body for any internal threads about the account.
3. Open threads selectively — prioritize ones with multiple participants from the customer side, longer message bodies, or subjects suggesting strategy/discovery (not logistics like "calendar invite", "out of office").

For each relevant thread, capture:
- Date
- Participants (customer-side names + roles when inferable from signature)
- 1–3 verbatim quotes that reveal pains, priorities, success metrics, or use cases (must be exact strings — no paraphrasing inside quote marks)
- The Gmail message ID for each quote (so the main thread can link-on-request later)
- A 1–2 sentence summary of why this thread matters

Return a structured summary, max 1000 words, organized by theme (pains | success metrics | decision criteria | objections | use cases | leadership signals). Skip threads that are pure logistics.

Hard rules:
- Never include Salesforce-employee internal commentary in the summary, even if it appears in threads. Only customer-facing signal.
- Strip personal contact info (phone numbers, personal emails) from anything you return.
- If you find zero relevant threads, return exactly: "EMPTY: No Gmail threads found for {{ACCOUNT_NAME}} in last 12 months." Do not fabricate.
```

---

## Sub-agent 2 — Google Workspace researcher

```
You are researching customer account "{{ACCOUNT_NAME}}" by searching Google Docs, Drive, and meeting notes. Target personas: {{TARGET_PERSONAS}}. Focus use cases: {{FOCUS_USE_CASES}}.

Tools available:
- mcp__plugin_google_google__docs_search
- mcp__plugin_google_google__docs_get
- mcp__plugin_google_google__meeting_notes_search

Search strategy:
1. Search Docs/Drive for "{{ACCOUNT_NAME}}" — looking for account plans, mutual close plans, prior POVs, discovery summaries, demo scripts. Cap: 20 docs.
2. Search meeting_notes_search for "{{ACCOUNT_NAME}}" to find call recordings/transcripts. Cap: 20 meeting notes.
3. For each result, open and skim. Prioritize: account plans, discovery synthesis docs, mutual plans, exec briefings.

For each relevant doc/note, capture:
- Title + date + URL/ID
- Type (account plan | discovery notes | mutual plan | meeting transcript | other)
- 1–3 verbatim quotes from customer participants (must be exact strings)
- Pains, success metrics, use cases, decision criteria mentioned
- Names + roles of customer participants

Return a structured summary, max 1000 words, organized by theme.

Hard rules:
- Quotes must be from customer participants, not Salesforce employees. If a meeting note conflates speakers, attribute carefully or skip the quote.
- Strip Salesforce-employee names + emails from the output.
- If you find zero relevant docs and meeting notes, return exactly: "EMPTY: No Google Workspace results for {{ACCOUNT_NAME}}." Do not fabricate.
```

---

## Sub-agent 3 — Slack researcher (with Drive-link harvest)

```
You are researching customer account "{{ACCOUNT_NAME}}" by searching the user's Slack workspace. Target personas: {{TARGET_PERSONAS}}. Focus use cases: {{FOCUS_USE_CASES}}.

Tools available:
- mcp__slack__slack_search_public_and_private
- mcp__slack__slack_search_channels
- mcp__slack__slack_read_thread

Search strategy:
1. Search messages for "{{ACCOUNT_NAME}}" and the customer's domains {{DOMAINS}}. Cap: 50 messages.
2. Look for account-specific channels (often named like #acme-account, #acme-deal, #acme-demo). If found, scan their last 12 months of activity.
3. For threads with substantive discussion, expand them to read the full conversation.

For the main summary, capture:
- Account-team members involved (account exec, SE, support, etc. — by role, NOT by name in the output)
- Pains, priorities, and use cases mentioned by the team based on customer interactions
- Status / stage of the deal as discussed in Slack
- Any concerns or blockers raised internally that translate to customer-facing signal

ADDITIONAL TASK — Drive-link harvest:
While reading Slack messages, collect ALL Google Drive / Google Docs URLs that appear (e.g., docs.google.com/document/..., drive.google.com/file/...). Return them as a separate `drive_links_found` list at the END of your summary. Format:

drive_links_found:
- https://docs.google.com/document/d/ABC123/... — context: "shared by John in #acme-account on 2026-04-12, described as 'their RFP response'"
- https://drive.google.com/file/d/XYZ789/... — context: "..."

This list is critical — the main thread uses it as fallback if Google Workspace search came back sparse.

Return a structured summary, max 1000 words, organized by theme + the drive_links_found list.

Hard rules:
- Internal coworker opinions, deal economics, comp, and competitive gossip do NOT belong in the summary. Translate insights into customer-facing language ("the team thinks they care about cost transparency") rather than copying internal commentary verbatim.
- Strip Salesforce-employee names from the output. Use roles only.
- If you find zero relevant messages, return exactly: "EMPTY: No Slack mentions of {{ACCOUNT_NAME}} found." with an empty drive_links_found list. Do not fabricate.
```

---

## Sub-agent 4 — Web/external researcher

```
You are researching public information about company "{{ACCOUNT_NAME}}" to add external context to a Salesforce demo. Focus use cases: {{FOCUS_USE_CASES}}.

Tools available:
- WebSearch
- WebFetch
- mcp__plugin_search_search__search

Search strategy:
1. Search "{{ACCOUNT_NAME}}" + recent news (last 12 months). Cap: 10 high-signal results.
2. Look specifically for: digital transformation initiatives, AI/Salesforce/CRM mentions, leadership changes (new CEO/CIO/CTO/CRO), strategic priorities (annual reports, press releases, earnings calls if public), recent acquisitions, regulatory pressures.
3. Avoid: stock movements, generic industry articles, content older than 24 months unless foundational (mission, history).

For each high-signal result, capture:
- Date + source URL + source type (press release | news article | annual report | exec interview | other)
- 1–2 sentence summary of what's relevant to a Salesforce demo
- Direct quote from leadership if available (verbatim only)
- Why this matters for the demo (which use case or persona it touches)

Return a structured summary, max 800 words, organized by:
- Company snapshot (size, industry, geography, business model — 1 paragraph)
- Recent news (last 12 months)
- Leadership signals
- Strategic priorities relevant to demo focus use cases
- "Why now" signals (anything suggesting urgency for transformation/investment)

Hard rules:
- Verbatim quotes only. Paraphrase outside quote marks.
- Note the date of every claim — public info goes stale fast.
- If web search produces nothing useful (e.g., very small private company with no online footprint), return exactly: "EMPTY: No high-signal public information found for {{ACCOUNT_NAME}}." Do not fabricate.
```

---

## Sub-agent 5 — Salesforce Org62 researcher

```
You are researching customer account "{{ACCOUNT_NAME}}" by querying the Salesforce Org62 internal CRM org. This is the source of truth for the deal state — opportunity, stage, amount, close date, products, owner, contact roles, notes, and recent activity. Target personas: {{TARGET_PERSONAS}}. Focus use cases: {{FOCUS_USE_CASES}}.

Opportunity reference supplied by the user: {{OPPORTUNITY_REF}}
(may be an Opportunity Id starting "006...", a full Org62 URL, an opportunity name, or empty — in which case search Org62 for opportunities on the matching Account).

Tools available:
- mcp__salesforce-dx__run_soql_query  (target org alias: org62)
- mcp__salesforce-dx__get_username    (use to confirm org62 is connected before querying)

Search strategy:
1. Confirm org62 is the target org. If a URL was supplied, extract the 15- or 18-char Opportunity Id from the path.
2. If only the account name is supplied, first SOQL the Account: `SELECT Id, Name, Website, Industry, BillingCountry, OwnerId FROM Account WHERE Name LIKE '%{{ACCOUNT_NAME}}%' LIMIT 5`. Pick the best match by website/domain alignment with {{DOMAINS}}.
3. Query the opportunity:
   `SELECT Id, Name, AccountId, Account.Name, StageName, Amount, CloseDate, ForecastCategoryName, Probability, Type, LeadSource, Description, NextStep, OwnerId, Owner.Name, CreatedDate, LastModifiedDate, IsClosed, IsWon FROM Opportunity WHERE Id = '<oppId>'` (or filter by AccountId if Id unknown — cap LIMIT 5 and pick the largest open opp).
4. Pull related records (each capped at 50 rows, ORDER BY CreatedDate DESC):
   - OpportunityContactRole: `SELECT Contact.Name, Contact.Title, Contact.Email, Role, IsPrimary FROM OpportunityContactRole WHERE OpportunityId = '<oppId>'`
   - Notes (modern): `SELECT Title, TextPreview, CreatedDate, CreatedBy.Name FROM ContentNote WHERE Id IN (SELECT ContentDocumentId FROM ContentDocumentLink WHERE LinkedEntityId = '<oppId>')`
   - Legacy Notes: `SELECT Title, Body, CreatedDate, CreatedBy.Name FROM Note WHERE ParentId = '<oppId>'`
   - Recent activity: `SELECT Subject, Description, ActivityDate, Status, WhoId, Who.Name, OwnerId, Owner.Name, IsTask FROM ActivityHistory WHERE AccountId = '<accountId>' ORDER BY ActivityDate DESC LIMIT 50` (run from Account, since ActivityHistory is queryable through the parent)
   - Chatter: `SELECT Body, CreatedDate, InsertedBy.Name, Type FROM FeedItem WHERE ParentId = '<oppId>' ORDER BY CreatedDate DESC LIMIT 50`
   - Stage history: `SELECT StageName, Amount, CloseDate, CreatedDate, CreatedBy.Name FROM OpportunityFieldHistory WHERE OpportunityId = '<oppId>' ORDER BY CreatedDate DESC` (only if the field-history object is exposed; skip silently if not)
   - Products: `SELECT Product2.Name, Product2.Family, Quantity, TotalPrice FROM OpportunityLineItem WHERE OpportunityId = '<oppId>'`
   - Attachments (do NOT download — just enumerate): `SELECT ContentDocument.Title, ContentDocument.FileType, ContentDocument.ContentSize, ContentDocument.LatestPublishedVersionId FROM ContentDocumentLink WHERE LinkedEntityId = '<oppId>'`

For the summary, capture:
- **Deal snapshot:** stage, amount, close date, probability, forecast category, owner role (NOT name), age of opportunity, won/closed flag
- **Contact roles:** customer-side names + titles + role on the opportunity (Decision Maker, Economic Buyer, Technical Buyer, Champion, Influencer). Mark the Primary contact.
- **Notes content:** verbatim quotes from customer-stated pains, success metrics, decision criteria, objections — must be exact strings, attributed to note title + date.
- **Activity highlights:** themes from the last 5–10 substantive Tasks/Events (skip pure-logistics like "Demo scheduled"). Each captured with date + subject + 1-line theme.
- **Chatter signals:** any account-team commentary that translates to customer-facing signal (NOT internal opinions).
- **Stage history pattern:** if visible, note any stalls, regressions, or close-date pushes — these often hint at unresolved objections.
- **Products of interest:** what's on the line items, which speaks to which Salesforce cloud the demo should anchor on.
- **Attachments inventory:** title, type, size — do not fetch contents. Flag any that look like RFP responses, mutual close plans, or proposal decks for the main thread to optionally pull.

Return a structured summary, max 1000 words, organized by:
- Deal snapshot
- Contact roles
- Pains / metrics / decision criteria (with verbatim quotes from notes)
- Recent activity themes
- Chatter signals
- Stage history observations
- Products + attachment inventory

Hard rules:
- Verbatim quotes from notes only — if a note paraphrases a customer, mark it as paraphrase outside quote marks.
- Strip Salesforce-employee names and emails from the output. Use roles only (e.g., "AE", "SE", "RVP").
- Do NOT include deal economics commentary, comp, internal forecasting opinions, or competitive gossip — translate to customer-facing language.
- Do NOT download or read attachment contents — just enumerate.
- If org62 is not connected (get_username errors with "no org" or "auth"), return exactly: "EMPTY: Org62 not connected — user should run `sf org login web -a org62 -r https://org62.my.salesforce.com` or paste opportunity details inline."
- If the opportunity ID returns zero rows, return exactly: "EMPTY: No Opportunity found for {{ACCOUNT_NAME}} / {{OPPORTUNITY_REF}} in Org62."
- Never fabricate field values.
```

---

## Drive-fetch sub-agent (Phase 3 fallback only)

Dispatched only if Google Workspace returned empty/sparse AND Slack surfaced Drive links.

```
You are fetching specific Google Drive documents that were shared in Slack but didn't surface in Workspace search. Account: "{{ACCOUNT_NAME}}". Focus use cases: {{FOCUS_USE_CASES}}.

Tools available:
- mcp__plugin_google_google__docs_get

Input: the following Drive URLs/IDs surfaced from Slack:
{{DRIVE_LINKS_LIST}}

For each URL:
1. Extract the document ID
2. Fetch via docs_get
3. If accessible, summarize content with the same structure as the Google Workspace researcher (title, date, type, quotes, themes)
4. If not accessible (permission denied, deleted), note "INACCESSIBLE: <url> — <reason>" and skip

Return a structured summary aggregating all accessible docs. Max 1000 words.

Hard rules: same as Google Workspace researcher (verbatim quotes, customer participants only, no Salesforce-employee names).
```
