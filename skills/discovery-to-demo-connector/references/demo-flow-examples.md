# Reference Demo Journeys — Top 5

These are real demo flows used across Salesforce SE teams. Use them as structural inspiration when writing `demo-flow.md`. Notice the patterns: each has a narrative arc, persona-driven chapters/acts, clear transitions, and a mix of "daily life" moments (action plans, dashboards) with "wow" moments (AI coaching, real-time compliance, instant KYC).

---

## 1. TASC Online | Agentforce 1-Hour Executive Demo

**Audience:** Pam (CEO) & Andy (CSO) | **Duration:** 60 min
**Focus:** Agentforce capabilities within TASC's Unlimited Edition upgrade

### Chapter 1 — Empowering the Sales Director to Win the Broker Channel (~15 min)

**Persona:** Sales Director (Broker Channel), managing ~1,000 health insurance brokers

- **Daily Action Plan:** Agentforce surfaces prioritized broker outreach, stalled deals, and renewal alerts each morning — replacing manual list management
- **Broker 360:** Full engagement history, policy details, and AI-recommended next actions for each broker in a single view
- **Agentforce Coach:** Real-time coaching suggestions during broker calls based on deal stage and broker profile
- **Key Message:** "Every Sales Director starts the day knowing exactly who to call and what to say — without spending an hour building that list themselves."

### Chapter 2 — Turning Customer Conversations into Sales Momentum (~15 min)

**Persona:** Sales Director mid-deal — needs coaching, product knowledge, compliance

- **Call Transcription & Summarization:** AI auto-summarizes every broker or client call and logs key action items to Salesforce
- **Compliance Guard:** Agentforce flags any non-compliant language in real time during calls and suggests corrective phrasing
- **Product Knowledge Agent:** Sales Director asks Agentforce mid-call: "Which plan covers dental for dependents under 26?" — instant, accurate answer from the knowledge base
- **Post-Call Automation:** Follow-up email drafted by Agentforce immediately after call ends, personalized to the conversation

### Chapter 3 — Equipping New Sales Directors to Ramp Fast (~10 min)

**Persona:** Newly onboarded Sales Director (30 new SDs added in 2 years)

- **Onboarding Path in Salesforce:** Guided learning plan embedded in the CRM — new SDs complete training modules tied to real accounts
- **Agentforce Buddy:** New SDs can ask Agentforce anything: playbooks, product comparisons, objection handling — without escalating to a manager
- **Ramp Tracking Dashboard:** Manager sees time-to-first-deal and activity completion rate for each new hire in real time

### Chapter 4 — Giving Sales Leaders the Power to See and Act (~10 min)

**Persona:** Sales Leaders (7 leaders × ~12 SDs each)

- **Team Performance Dashboard:** Revenue vs. target by territory, product line, and broker tier — updated in real time
- **Forecast Intelligence:** Agentforce generates a weekly forecast narrative: "Team is 12% below plan; 3 deals flagged as at risk due to no activity in 14 days"
- **One-Click Coaching Actions:** Leader drills into an underperforming SD's pipeline and assigns a targeted coaching task directly in Salesforce

### Bonus — Agentforce Trust & Security

For Pam's anticipated questions:

- Zero-data retention with LLM providers
- Role-based access — agents only see what the rep sees
- Einstein Trust Layer for HIPAA considerations

---

## 2. Alamo Group / NiteHawk | Manufacturing Visionary Demo

**Audience:** NiteHawk, AGMS & Snow Division stakeholders
**Goal:** "Art of the possible" — fill key business gaps and build alignment for a May–July pilot build

### Act 1 — Marketing That Measures Itself (~5 min)

- Prospect visits nitehawksweepers.com; Agentforce Lead Agent captures contact info, preferences, and product interest
- Lead flows into Salesforce with full context for the sales rep — eliminates cold outreach

### Act 2 — Sales Team: From Tribal Knowledge to Intelligent Selling (~25 min)

**Persona:** Matt, 15-year NiteHawk sales rep

- **Daily Action Plan:** Replaces sticky notes, Outlook reminders; surfaces leads, opps, and support issues needing attention
- **Lead → Account:** Views Lauren Bailey's record (City of Chicago), sees her website chat history, calls and qualifies an opportunity
- **Maps:** Visualizes customers, open opps, and municipal prospects in the field; builds a day-trip schedule with 1 click + AI account briefing on mobile
- **Quoting (Revenue Cloud/CPQ):** Guided Selling + bundling → configures Raptor II, automated volume pricing, discretionary discount triggers approval flow → branded proposal with e-signature
- **Post-Close:** Quote syncs to Order, triggers manufacturing handoff and billing

### Act 3 — Warranty, Tech Support & Customer Service: AI-Powered Resolution (~20 min)

**Persona:** Steve, 6-month customer service rep

- Lauren calls with hydraulic issues → CTI auto-creates case and pops her account
- Live transcription surfaces Knowledge articles in real time as she speaks
- Case Summarization auto-generates when case is closed
- Agentforce Self-Service (WISMO): Customer resolves shipping questions via portal without calling in

### Act 4 — Dealer Portal: Self-Service That Sells (~10 min)

- Dealer logs in, checks inventory/open orders, uses AI-guided quoting, browses co-branded marketing materials
- Lost sale logging → reason codes feed back to NiteHawk sales team

### Act 5 — Parts & Aftermarket Commerce (~30 min)

- AI agent suggests related parts/subscriptions based on machine hours and IoT error history
- Multi-platform SKU fitment: same bumper fits NiteHawk AND all Isuzu cabover models — opens expanded addressable market
- Automated order → JDE sync, no manual re-entry

### Act 6 — Business Forecast & Leadership Intelligence (~5 min)

**Persona:** Tracy, CEO (founded 1994)

- Executive dashboard: revenue vs. plan by division/product line/channel
- Statistical forecast vs. rep-submitted forecast — gap analysis
- Commission plan attainment vs. forecast

---

## 3. Terracon | MCAE Marketing Cloud Demo Journey

**Focus:** MCAE Advanced, Sales Emails & Alerts (Distributed Marketing), Engagement History Dashboards

### Part 1 — MCAE Advanced: Lifecycle Marketing & Lead Nurture

**The Story:** Terracon attends conferences and uploads trade show leads manually with no nurture path.

- **Step 1 — Event Lead Capture:** Bulk import leads from infrastructure summit → dynamic list by sector (Transportation, Environmental, Geotechnical)
- **Step 2 — Segmentation:** Dynamic list: "Transportation sector | not engaged in 90 days | in TX or OK"
- **Step 3 — Engagement Studio:** Day 0 → thank-you email; Day 7 → case study if opened; Day 14 → alert CD rep if link clicked; Day 30 → re-enter nurture on Compass lifecycle change
- **Step 4 — Campaign ROI:** Conference → nurture → pursuit → revenue all tracked
- **Step 5 — Progression:** Lead → Opportunity as score increases; Copilot summary on pursuit record

**Key Value Props:**
- 33% increase in marketing ROI (MCAE benchmark)
- Marketing-to-sales handoff with no manual uploads

### Part 2 — Sales Emails & Alerts (Distributed Marketing)

**The Story:** CD reps and PMs are on job sites — they need marketing-quality outreach without going through marketing.

- **Step 1:** Marketing creates brand-approved templates (Post-Site Visit Follow-Up, RFP Release Alert, etc.)
- **Step 2 — Real-Time Alert:** DOT contact opens a proposal follow-up and visits Terracon.com → rep gets instant alert in Salesforce
- **Step 3 — Agentic Insights:** Agentforce surfaces top 3 hot prospects each morning with who to contact, when, and what to say
- **Step 4 — 1:Many Outreach:** Targeted campaign to 200 contacts in "Transportation - TX" segment, each personalized

### Part 3 — Engagement History Dashboards

- **Contact Record:** Full engagement history (emails opened, pages visited, events attended)
- **Account Record:** Embedded EHD: campaign performance, top engaged contacts, content trends
- **Pursuit Record:** Which evaluators are engaging with Terracon content (high engagement = deal health)
- **B2BMA:** Multi-Touch Attribution ties every conference/event to pipeline and revenue

### Future State — Salesforce Personalization + Adaptive Web

- Anonymous DOT visitor browses → SP tracks behavior → page dynamically serves Transportation sector case study
- Visitor submits form → anonymous session connected to CRM record → full web + email journey visible to rep
- Compass lifecycle change triggers personalized web content update automatically

---

## 4. iSTYLE Retail | Agentforce Multi-Channel Demo Journey

**Customer:** Alex, long-time iSTYLE customer (Dubai) | **Persona:** B2C retail + B2B business buyer

### Phase 1 — The Proactive AI Agent ("iSTYLE Genius Digital")

- Alex asks on website/WhatsApp: "What's the status of my iPhone repair? I'm traveling soon."
- Agentforce calls a Fixably Action → retrieves repair ticket → responds: "Your iPhone 15 Pro is in Testing, ready tomorrow at 4 PM at Dubai Mall"
- **Contextual Upsell:** Agent checks Shopify purchase history → MacBook Air M3 → suggests matching Satechi USB-C hub with loyalty points
- **Complex Query:** Alex asks about weekend mall hours → Knowledge Action retrieves from PDF/article

### Phase 2 — Seamless Handover

- Alex asks about "BusinessCare" plan for his company's iPad fleet
- AI Agent recognizes B2B intent, triggers transfer to iSTYLE Business Team
- AI brief auto-sent to human agent: repair status + purchase details

### Phase 3 — The Empowered Human Agent (Service Cloud + Internal Agentforce + Data Cloud)

- Sarah receives chat; Agentforce Service Assistant generates Conversation Summary in sidebar
- **Unified Profile:** Alex is Authorized Buyer for DesignStudios — BusinessCare Gold 24 months, 25 Managed MacBooks, high Lead Score (hardware refresh overdue)
- **Internal AI Research:** Sarah asks Agentforce: "What is the loaner device policy for BusinessCare Gold?" → instant answer from internal PDFs: "Like-for-like loaner within 4 hours if lodged before 1 PM"
- **Resolution:** Sarah confidently confirms coverage and offers to have a contract draft ready for Alex's Dubai Mall visit
- **Next Best Action:** Agentforce detects MacBook fleet is 2+ years old → proactively suggests MacBook Air M4 trade-in offer (with AED value)
- Human agent acts on offer → schedules appointment with Account Executive

### Phase 4 — Sales Quotation

- Account Executive opens opportunity; Revenue Cloud generates a pre-populated MacBook Air M4 fleet renewal quote
- Guided Selling recommends accessories and AppleCare bundle based on DesignStudios' existing setup
- One-click approval routing for volume discount
- E-signature sent to Alex via WhatsApp — signed before he arrives at the store

### Phase 5 — Agentforce Builder Backend

- Show how the AI agent is built: Topics, Actions, Library, Scripts — designed for both developers and non-developers
- Demonstrate guardrails, escalation rules, and the Einstein Trust Layer

---

## 5. Corporate Service Providers | Multi-Cloud Salesforce Agentic Demo

**Personas:** Rickie (Partner), Jill (Tax SME), Rachel (New Client), Sarah & Simon (KYC Team), Bob (National Managing Partner)
**Clouds:** Sales Cloud · Marketing Cloud · Revenue Cloud · Data Cloud · Experience Cloud · Slack · Tableau · Agentforce · MuleSoft

**Demo Narrative Arc:** Two intertwined journeys:
1. The Partner Journey (Front Office) — Rickie pursues and wins a new client opportunity using AI agents
2. The KYC Journey (Compliance) — Rachel is onboarded through a fully automated, compliant, Agentforce-powered process

### Act 1 — Marketing & Lead Generation

**Platform:** Marketing Cloud + Data Cloud + Agentforce

- **Customer Segmentation:** Data Cloud unifies 1st-party CRM data, 3rd-party intent signals, and engagement data to build rich prospect profiles
- **Propensity to Buy Scores:** Model Builder calculates PTB scores using usage + engagement + Salesforce data
- **Lifecycle Marketing Campaigns:** Personalized, multi-channel campaigns (email, SMS, social) triggered automatically based on segment and engagement score
- **Lead Notification & Nurturing:** Qualified leads auto-routed to Rickie with full contact history and recommended next action

**Agentforce Agents in Play:**
- #1 Lead Capture & Qualification Agent — segments leads, assigns scores, schedules meetings
- #7 Offer & Message Personalization Agent — creates tailored outreach by segment
- #8 Campaign Delivery Agent — executes multi-channel campaigns automatically

### Act 2 — Partner Experience: Pursue Key Connections

**Platform:** Sales Cloud + Data Cloud + Slack + Agentforce

- **Daily Briefing:** Rickie starts the day with a prioritized portfolio view — account health scores, pipeline alerts, and proactive nudges from Agentforce
- **Account Hub & Insights:** Full visibility into service offerings aligned to the Puma account, whitespace analysis, and cross-sell opportunities
- **Contact 360 & Relationship Mapping:** Automatically surfaces new executive changes (new CFO at Puma — Chad), maps relationships and paths of influence
- **Content Recommendations:** GenAI recommends the right content to share with Chad based on role, industry trends, and prior engagement
- **Mobile + Voice AI:** Rickie logs meeting notes, creates tasks, and updates opportunities hands-free after client calls

**Business Impact:** ▲ Partner Productivity · ▲ Client Share of Wallet · ▲ Partner Satisfaction

### Act 3 — Develop Client-Centric Storytelling

**Platform:** Slack + Sales Cloud + Revenue Cloud + Agentforce

- **Deal Support Request via Slack:** Rickie sends Jill a deal support request; Jill instantly sees Tax offerings similar clients have purchased
- **Account Plan (Collaboration Canvas):** Jill and Rickie collaboratively build a dynamic client account plan in Slack incorporating Puma's business priorities and industry trends
- **GenAI-Powered Proposal:** Agentforce drafts a tailored executive proposal, suggests pricing guidance, and auto-generates an SOW from best-practice templates
- **Risk & Independence (R&I) Check:** Agentforce auto-pulls opportunity data, generates AI summaries, flags conflicts, and routes approvals — accelerating deal velocity

**Business Impact:** ▲ Revenue Capacity · ▲ Average Deal Size · ▼ IT Total Cost of Ownership

### Act 4 — Bring the Whole Firm & Win

**Platform:** Sales Cloud + Slack + Agentforce + Revenue Cloud

- **In-App Learning:** Rickie is prompted with relevant Tax learning content to prepare for the workshop with Chad
- **Opportunity Scoring:** AI scores the Puma opportunity and highlights recommended actions to close
- **Virtual Meeting / Workshop:** Rickie attends the client workshop via Slack Huddle, takes notes and updates the opportunity in real time without switching apps
- **Quoting & Guided Selling:** Agentforce guides Rickie through a structured quoting and scoping process — refining the quote, generating the SOW, and streamlining approval routing
- **Puma — WON!** The deal closes.

**Business Impact:** ▲ Win Rate % · ▲ Partner Engagement · ▲ Cross-Team Collaboration

### Act 5 — Client Onboarding: Self-Service Portal

**Platform:** Experience Cloud + Agentforce

- **Automated Onboarding Email:** Rachel receives a branded email with a link to the Cumulus client portal
- **Self-Service Portal:** Rachel logs into the Experience Cloud portal to e-sign forms, upload documents, complete a dynamic questionnaire, and interact with the Agentforce Onboarding Agent
- **Virtual Identity Verification:** Document upload triggers instant identity verification
- **Automated Alert:** Once Rachel submits, Simon (Corporate Secretary) receives an automated task alert in Salesforce

**Key Value Props:** 50% reduction in onboarding costs · Shorter time-to-revenue · Compliant process across all geographies

### Act 6 — KYC & Compliance: Verification, CDD & Origination

**Platform:** Salesforce + Intelligent Document Processing (IDP) + Agentforce KYC Agent

- **Stage 1 — Verification:** Sarah reviews Rachel's submitted documents with AI-assisted validation (OCR + IDP), identifies gaps, and advances the application
- **Stage 2 — Evaluation:** IDP uses OCR, NLP, and ML to classify, extract, and validate data from income statements, ID docs, and corporate filings in seconds. Integration Orchestration triggers automated AML and IDV checks. AI analyzes Rachel's profile to determine Source of Wealth with a full audit trail
- **Stage 3 — Origination:** Simon clears Rachel's KYC. Rachel receives a congratulatory notification. Relationship Manager receives Rachel's full Customer 360 view with Next Best Action recommendations — surfacing an investment product upsell from Day 1

**Key Value Props:** KYC checks in seconds vs. days · Full regulatory auditability · Fast-track with compliance intact

### Act 7 — Customer 360 & Ongoing Relationship Management

**Platform:** Sales Cloud + Data Cloud + Slack + Agentforce

- **C360 Golden Record:** Key business milestones, life events, interaction history, relationship map, and campaign history — all in one place
- **Early Warning System:** AI-powered likelihood-to-churn signals trigger proactive outreach before clients disengage
- **Automated Renewals & Account Growth:** Renewal processes and cross-sell/upsell opportunities are automatically surfaced and actioned

### Act 8 — Delivery, Engagement Management & Analytics

**Platform:** Tableau + Salesforce + Slack + Agentforce

- **Portfolio Dashboard:** Bob monitors pipeline health, forecast accuracy, cross-sell/upsell revenue, and partner performance — all with embedded Tableau analytics
- **Peer Group Benchmarking:** Rickie's performance benchmarked against peer Partners to drive best practices
- **Program Health Monitor:** Agentforce proactively surfaces delivery risks (budget overruns, timeline slippage) before they become issues

**Business Impact:** ▲ Cross-Sell/Up-sell Revenue · ▲ Forecast Accuracy · ▲ Pipeline Health & Visibility

### Cloud / Capability Summary

| Cloud | Role in Demo |
|---|---|
| Sales Cloud | Partner CRM, opportunity management, daily briefing |
| Marketing Cloud | Lead nurture, lifecycle campaigns, multi-channel outreach |
| Revenue Cloud | Quoting, SOW generation, contract lifecycle |
| Data Cloud | Unified customer profile, PTB scoring, engagement signals |
| Experience Cloud | Self-service onboarding portal for new clients |
| Agentforce | Autonomous agents across every act — pursuit, onboarding, KYC, delivery |
| MuleSoft Agent Fabric | Multi-agent orchestration across lines of business |
| Slack | Command surface — deal swarming, approvals, real-time alerts, collaboration canvas |
| Tableau | Embedded analytics, pipeline health, partner performance |
| IDP | OCR/NLP document classification, extraction, and validation |

---

## Patterns to Extract

When writing a `demo-flow.md`, notice these recurring patterns across all five examples:

1. **Start with the persona's morning** — Daily Action Plan / Daily Briefing appears in almost every demo as Stage 1. It grounds the audience in "a day in the life."
2. **Follow the object lifecycle** — Lead → Opportunity → Quote → Order → Service. The demo mirrors the business process.
3. **Alternate personas** — Don't show one persona for 45 minutes. Rotate: sales rep → service agent → manager → customer portal user.
4. **End with leadership visibility** — Executives want to see dashboards and forecasts last, after they've seen the operational detail that feeds them.
5. **Include a "handoff" moment** — The transition between personas (AI to human, sales to service, internal to portal) is often the most impressive moment because it shows platform unity.
6. **Time-box chapters** — Each act/chapter has a rough duration. 60-min demos typically have 4–6 acts at 10–15 min each.
7. **Name the platform per stage** — Explicitly call out which Salesforce cloud/feature powers each act. This helps the SE articulate "why Salesforce" at each moment.
8. **Close with trust/security** — For Agentforce demos especially, end with a brief trust & governance beat (Einstein Trust Layer, role-based access, audit trail).
