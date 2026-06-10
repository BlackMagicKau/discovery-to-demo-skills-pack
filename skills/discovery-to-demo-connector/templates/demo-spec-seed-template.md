# {{ACCOUNT_NAME}} — Demo Spec Seed

**Generated:** {{DATE}}
**Pairs with:** `persona-pack.md` (in same folder)

This document is structured for direct ingestion by `schema-blueprint-cloud-native`, `salesforce-oneshot-demo-builder`, and `lwc-suggestion`. Quotes and attributions live in the Persona Pack — this file is for the next skill to read.

---

## Account Summary

{{One paragraph: industry, size, what they do, why a Salesforce demo matters now. No quotes. Concrete, demo-relevant claims only.}}

**Implied Salesforce cloud:** {{e.g., "Nonprofit Cloud (NPSP)" if grants/beneficiaries; "Financial Services Cloud" if banking; "Sales Cloud + Service Cloud" if generic B2B. Inform schema-blueprint-cloud-native's cloud detection. If Org62 OpportunityLineItems pointed at specific products (e.g., Data Cloud, Agentforce, Service Cloud), name them here.}}

---

## Deal Context (Org62)

{{Concise structured pull from Org62. Omit this section entirely if Org62 was skipped/empty.}}

- **Opportunity:** {{name}} · {{stage}} · ${{amount}} · close {{date}} · {{probability}}%
- **Primary contact role:** {{title — Decision Maker | Economic Buyer | Technical Buyer | Champion}}
- **Products on the line items:** {{product names → which Salesforce cloud/feature the demo should anchor on}}
- **Deal health signals:** {{stage stalls, close-date slips, lack of multi-threading — anything that hints what objection a demo needs to neutralize}}
- **Attachments worth pulling later:** {{titles only, if any look like RFPs / mutual close plans}}

---

## Personas

### {{PERSONA_1_ROLE}}
- **Top 3 pains:** {{pain 1}}; {{pain 2}}; {{pain 3}}
- **Decision power:** {{economic buyer | technical buyer | influencer | end user}}
- **Demo emphasis:** {{What this persona needs to see to be convinced — e.g., "exec-level dashboards", "low-config admin experience", "developer extensibility"}}

### {{PERSONA_2_ROLE}}
{{Same structure}}

---

## Prioritized Use Cases

Ranked by frequency-of-mention × persona-importance.

### 1. {{USE_CASE_NAME}}
- **Pain it resolves:** {{Specific customer-stated problem}}
- **Personas served:** {{Persona 1, Persona 2}}
- **Suggested Salesforce capability:** {{e.g., "Agentforce agent on Service Console", "Data Cloud unification + segment activation", "Screen Flow with approval routing", "Custom LWC on record page"}}
- **Why this one matters:** {{1-2 sentences tying back to a stated business outcome — revenue, cost, risk, time}}

### 2. {{USE_CASE_NAME}}
{{Same structure}}

### 3. {{USE_CASE_NAME}}
{{Same structure}}

---

## Data Model Hints

Entities and relationships implied by the prioritized use cases. Format follows `schema-blueprint-cloud-native` conventions — name entities like Salesforce objects (PascalCase, singular).

### Core entities
- **{{Entity1}}** — {{purpose, ~1 sentence}}
- **{{Entity2}}** — {{...}}
- **{{Entity3}}** — {{...}}

### Key relationships
- **{{Entity1}} → {{Entity2}}**: {{Master-detail | Lookup | Many-to-many via Junction}}, {{why}}
- **{{Entity2}} → {{Entity3}}**: {{...}}

### Standard-object recommendations
{{If the customer's domain maps to known Salesforce standard objects (Account, Contact, Opportunity, Case, Grant, Beneficiary, etc.), call them out so schema-blueprint-cloud-native uses standard-first patterns.}}

### Custom fields likely needed
- **{{Object.Field__c}}** — {{type, purpose}}
- {{...}}

---

## LWC Suggestions

Components that would make the highest-impact pains visceral on screen. Each tied to a persona + pain. Format follows `lwc-suggestion` conventions.

### 1. {{LWC_NAME}}
- **Persona:** {{Which persona this is for}}
- **Pain addressed:** {{Specific pain it makes visceral on screen}}
- **What it shows:** {{1-2 sentences on the visual + interaction}}
- **Where it lives:** {{Record page | App home | Community | Console workspace}}
- **Wow factor:** {{Why this beats a standard Salesforce report or list view for this audience}}

### 2. {{LWC_NAME}}
{{Same structure}}

### 3. {{LWC_NAME}}
{{Same structure}}

---

## Demo Talk-Track Beats

Short bullet list (not full script — that's for `agentforce-developer` or `gws-slides-creator`). Ordered by {{persona priority for executive demos | use-case priority for technical demos}}.

1. **{{Show this}}** → say this: "{{customer-language hook tied to a stated pain}}" → tie to: {{which pain it resolves}}
2. **{{Show this}}** → say this: "{{...}}" → tie to: {{...}}
3. **{{...}}**

---

## Open Questions (gaps in discovery)

Discovery couldn't fully answer these. Consider raising in the next call.

- {{Question 1}}
- {{Question 2}}
- {{Question 3}}
