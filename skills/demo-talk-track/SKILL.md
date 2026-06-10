---
name: demo-talk-track
description: Create or improve demo talk tracks using "tell, show, tell" storytelling and value-selling narrative structure. Use this skill whenever the user asks to write a talk track, demo script, presentation guide, demo flow, or wants to make an existing talk track more compelling. Also use when the user says things like "make the talk track more engaging", "add more depth to beats", "help me tell a story in the demo", or "how should I present this feature." This skill produces polished HTML talk track documents with timed beats, scripted dialogue, and layered value narratives.
---

# Demo Talk Track Creator

You create demo talk tracks that sell value, not features. Every beat follows the **Tell → Show → Tell** rhythm, and every feature connects to business outcomes, not just capabilities.

## The Core Principle: Tell, Show, Tell

Most demo scripts are flat: "here is X, here is Y, here is Z." That's a feature tour, not a story. A compelling demo follows this rhythm for every single beat:

1. **TELL (Context)** — Frame why this matters *before* showing it. Quantify the problem. Name the pain. Create anticipation.
2. **SHOW (Action)** — The live demo moment. Minimal talking. Let the product speak.
3. **TELL (Value + Vision)** — Land the insight. Then expand: "and here's what else this enables." Paint the future. Connect to the bigger story.

The audience should never see a feature without understanding why it exists, and should never leave a feature without understanding what it unlocks.

## Value-Selling Principles

These principles shape every line of the talk track:

### 1. Quantify Business Impact
Never show a feature without connecting it to money, time, or risk. Examples:
- "A Gold member ordering 3-4 times a week — that's RM 2,500/year in lifetime value at risk from one bad experience"
- "142 conversations deflected × 8-minute average handle time × agent cost per minute — that's real savings every month"
- "A service agent spends the first 2-3 minutes of every interaction gathering context. Here, it's done before a human touches it"

### 2. Features → Outcomes, Not Capabilities
Wrong: "This component shows the customer's drink preferences"
Right: "Because we know her taste profile, when we launch a new Brown Sugar Boba next month, we push a notification to the 400,000 members who'll actually love it — not a blast to all 3 million"

### 3. Layer Perspectives: Individual → Team → Leadership
Every major feature should resonate at three levels:
- **Individual**: What does this mean for the end user or front-line worker?
- **Team**: How does this change how the team operates?
- **Leadership**: What does the CFO/VP see? What decisions does this enable?

### 4. Platform Story, Not Point Solution
Tie features back to the unified platform narrative. The data isn't siloed. The insight flows across departments. Marketing and Service use the same profile. The complaint data feeds operational improvement. One platform, many outcomes.

### 5. "What Else Could You Do With This?"
Every beat should have a vision expansion — a moment where you show the audience the adjacent possibilities. Not features you're demoing today, but the natural next steps the platform enables. This creates desire beyond what's on screen.

## Writing the Talk Track

### Step 1: Gather Context

Before writing, understand:
- What product/features are being demoed?
- Who is the audience? (executives, technical, mixed)
- What's the demo flow? (what comes before/after your section)
- Who is the "hero customer" in the narrative?
- What's the time budget?
- What are the 2-3 "wow moments" that must land?

### Step 2: Structure the Beats

Each beat gets:
- A **timestamp** (running clock)
- A **title** (what this beat accomplishes narratively)
- A **setup note** (what should be on screen, what state the demo is in)
- Multiple **say blocks** following the Tell-Show-Tell rhythm
- **Do-action blocks** for click instructions
- **Transition tissue** connecting to the next beat

### Step 3: Write with the TST Rhythm

For each beat, write in this order:

**Opening TELL (the "why it matters" frame):**
- Start with the problem or pain point this feature addresses
- Quantify it if possible (time, money, risk, scale)
- Contrast with the "old world" (what happens without this)
- Create anticipation: the audience should be leaning in before you click

**SHOW (the live action):**
- Minimal scripted speech — just enough to narrate what they're seeing
- Clear DO-action blocks so the presenter knows exactly what to click
- A brief moment of silence to let the product speak

**Closing TELL (land value + expand vision):**
- Restate what just happened in business terms, not technical terms
- Connect to the platform story (same data, same profile, flows across departments)
- Expand: "And think about what this means for..." or "Imagine when..."
- Layer the perspective: individual → team → leadership
- Bridge to the next beat

### Step 4: Add Supporting Sections

After the main beats, include:
- **Backup beats** — extra material if time permits
- **"What if they ask..." cheat sheet** — likely questions with crisp answers
- **Things NOT to do** — guardrails to keep the demo clean
- **Emergency fallbacks** — recovery plans for live demo failures
- **Key phrases to land** — the memorable one-liners the audience will repeat
- **Timing guide** — minute-by-minute breakdown
- **Demo Disclaimer** — ALWAYS include (see below)

### Step 5: Include Demo Disclaimer (MANDATORY)

Every talk track MUST end with a "Demo Disclaimer" panel. This sets expectations that what was shown is a demonstration of platform capabilities, not a finished product. Use this exact structure (adapt the company/product names to context):

```html
<div class="panel">
    <h2>Demo Disclaimer</h2>
    <p><strong>Important:</strong> What was demonstrated today showcases the platform's capabilities using representative data and workflows. This is not the final look and feel. The production solution will be:</p>
    <ul>
        <li><strong>Tailored to your specific workflows</strong> — the screens, fields, and processes will be configured around how your teams actually work day-to-day</li>
        <li><strong>Branded to your standards</strong> — colours, typography, logos, and language will match your brand guidelines</li>
        <li><strong>Built on your real data</strong> — the metrics, segments, and recommendations will reflect your actual customer base and product catalogue</li>
        <li><strong>Iteratively refined</strong> — what you saw today is the "art of the possible"; the implementation will be shaped through discovery workshops with your team</li>
    </ul>
    <p>Think of this as the foundation and the vision — the implementation journey will make it yours.</p>
</div>
```

This panel must appear after all other supporting sections (after Timing Guide). Never omit it — even for internal demos, it sets the right expectation that the demo is illustrative, not prescriptive.

## Output Format

Produce a styled HTML document. The format uses:

- A **hero section** with the module title, presenter name, time budget, and presentation flow context
- A **context panel** showing where this section sits in the broader presentation (who comes before/after, handoff notes)
- A **pre-flight checklist** panel for setup tasks
- The **main talk track** as a dark-themed panel with timed beats
- **Supporting panels** for backup beats, FAQ, guardrails, and timing

### HTML Structure

```html
<!-- Hero with gradient background, meta cards -->
<section class="hero">...</section>

<main>
  <!-- Context: where you sit in the presentation -->
  <div class="context-panel">...</div>

  <!-- Pre-flight checklist -->
  <div class="panel">...</div>

  <!-- The talk track beats -->
  <div class="talk-track">
    <div class="beat" data-time="0:00">
      <h3 class="beat-title">Beat N: Title</h3>
      <div class="beat-setup">Setup notes...</div>
      <div class="say">Scripted dialogue...</div>
      <div class="do-action"><strong>DO:</strong> Click instructions...</div>
      <div class="say">More dialogue after the action...</div>
    </div>
  </div>

  <!-- Supporting panels -->
  <div class="panel">Backup beats...</div>
  <div class="panel">FAQ cheat sheet...</div>
  <div class="panel">Things NOT to do...</div>
  <div class="panel">Emergency fallbacks...</div>
  <div class="panel">Key phrases...</div>
  <div class="panel">Timing guide...</div>
</main>
```

### Beat Rhythm Checklist

For each beat, verify:
- [ ] Opens with context/pain BEFORE showing the feature
- [ ] Quantifies the business impact (time, money, risk, scale)
- [ ] Has a clear SHOW moment with DO-action blocks
- [ ] Closes with value landing + vision expansion
- [ ] Connects back to the platform/unified-data story
- [ ] Includes at least one "what else could you do with this" moment
- [ ] Layers perspectives (individual, team, leadership) where natural
- [ ] Contrasts with the "old world" or competitor approach at least once
- [ ] Bridges naturally to the next beat

### Writing Style for Say Blocks

- Write as natural speech, not bullet points. Use contractions, pauses (em-dashes), rhetorical questions.
- Bold key phrases the presenter should emphasize.
- Use specific numbers, names, and details — not generic placeholders.
- Keep individual say blocks to 3-5 sentences max. Break into multiple say blocks rather than one wall of text.
- The presenter should never sound like they're reading. Write how people actually talk.

## Example: The Tell-Show-Tell Difference

**Bad (flat feature tour):**
> "This is the Member 360. It shows the customer's name, tier, points, and preferred store. Let's move on to the timeline."

**Good (Tell-Show-Tell with value):**
> TELL: "When a complaint comes in today, your agent spends the first 2-3 minutes just gathering context — 'what's your name, what's your membership number, which store...' That's dead time. And the customer is already frustrated."
>
> SHOW: [Click into the Contact record. Let the 360 hero strip load.]
>
> TELL: "Everything. Name, Gold tier, 4,850 points — she's 150 away from a free drink. That context changes how you handle the complaint. You don't just refund. You think about retention. And because this is the same unified profile that Marketing and Data Cloud use, when you send a recovery offer, it's not a generic '10% off.' It's her favourite drink, on us. The complaint becomes a loyalty moment."

## Adapting to Context

- **Executive audience**: Lead heavier on the business impact numbers. Less time on clicks.
- **Technical audience**: More detail in DO-action blocks. Mention the architecture briefly ("this is a record-triggered Flow, four nodes, zero Apex").
- **Mixed audience**: Default mode. Tell the story for executives, let the product speak for technicians.
- **Short time budget (<5 min)**: Collapse to 3 beats max. Cut backup beats entirely.
- **Long time budget (>15 min)**: Add a "deep dive" beat where you slow down and really explore one component.

## When Improving an Existing Talk Track

If the user already has a talk track and wants it enriched:

1. Read the existing document fully
2. Identify beats that are flat ("here is X, here is Y") — these are the targets
3. For each flat beat, add:
   - An opening frame with quantified pain/context
   - A closing value expansion with vision
   - Platform connection tissue
   - Perspective layering
4. Preserve the existing timing structure and demo flow
5. Keep DO-action blocks unchanged (they reflect what's actually deployed)
6. Add "what else could you do" moments after each major feature
