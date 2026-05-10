---
name: douzhuan-xingyi
description: 斗转星移 (Douzhuan Xingyi) — "return the opponent's methods upon themselves." Analyzes competitors, rivals, or alternative products in depth, extracts their strategies and tactics, then generates counter-strategies and improvement ideas for the user's own project. Use when the user asks to "analyze this competitor", "what can we learn from X", "counter this strategy", "以彼之道还施彼身", or needs reverse-engineering of a rival's approach.
---

# 斗转星移 · Competitive Counter-Analysis

Their blade becomes your blade. Their strategy becomes your advantage.

## Philosophy

斗转星移：**以彼之道，还施彼身**。不是打探情报然后照抄，而是深度理解对手的招式，看清其破绽与可借之处，反过来优化自己的策略。对手的强处可借鉴，弱处可攻击，空白处可占领。

## When to Trigger

- "分析一下这个竞品"
- "他们这个功能做得很好，我们能怎么借鉴？"
- "针对这个竞争策略，我们的对策是什么？"
- "以彼之道还施彼身"
- "What can we learn from this competitor?"
- "从X的成功/失败中，我们能得到什么？"

## Core Workflow

### Phase 1: Reconnaissance — 知己知彼

Gather comprehensive intelligence on the target.

**Step 1.1 — Surface scan**
Collect available information:
- Product pages, documentation, changelogs
- GitHub repos (README, issues, PRs, release notes)
- Blog posts, talks, marketing materials
- Reviews, user feedback, community discussions
- Pricing, positioning, target audience

Use `web_fetch` and `web_search` as needed.

**Step 1.2 — Deep structure analysis**
Map their offering across these dimensions:

```
📊 Competitor Profile: [Name]

  Product:
  - Core value proposition
  - Key features & capabilities
  - Technology stack (if visible)
  - UX/Design approach
  - Pricing model

  Strategy:
  - Target audience & positioning
  - Growth channels & distribution
  - Content/marketing strategy
  - Community/ecosystem approach

  Strengths:
  - [What they do better than anyone]
  - [What users love]
  - [Their moat / defensibility]

  Weaknesses:
  - [Feature gaps]
  - [UX pain points]
  - [Strategy blindspots]
  - [Market segments they ignore]
```

### Phase 2: Ring of Reflection — 还施彼身

For each significant finding, apply the reflection framework:

**2.1 — Mirror (What to absorb?)**
> "They do X exceptionally well. Could we adapt this approach?"
- Don't copy — adapt the underlying principle to your context
- Only absorb if it fits your project's identity and goals

**2.2 — Counter (Where to strike?)**
> "Their weakness at Y creates an opportunity for us."
- Feature gaps you can fill
- UX pain points you can solve better
- Market segments they underserve
- Technical limitations you can exploit

**2.3 — Avoid (What to learn from their failures?)**
> "They made mistake Z. We should do the opposite."
- Failed features, abandoned strategies
- User complaints and churn reasons
- Technical debt or architecture issues

**2.4 — Differentiate (How to be unmistakably you?)**
> "They own X space. Where's the white space we can own?"
- Don't fight their strength head-on
- Find orthogonal value propositions
- Decide what you will NOT do (strategic sacrifice)

### Phase 3: Strategy Generation

Transform reflections into actionable strategies:

```
⚔️ 斗转星移 · Counter-Strategy Report

  Target: [Competitor Name]
  Intelligence gathered: [summary of sources]

  🟢 Mirrors (Adapt & absorb):
  1. [Their strength] → [Our adaptation] — [how it fits our project]
  2. ...

  🔴 Counters (Exploit weaknesses):
  1. [Their weakness] → [Our counter-move] — [expected impact]
  2. ...

  ⚪ Avoids (Learn from failures):
  1. [Their mistake] → [Our safeguard]
  2. ...

  🟡 Differentiators (Own the white space):
  1. [White space opportunity] → [Our unique position]
  2. ...

  🎯 Priority Actions:
  1. [Highest-impact action] — [why first] — [effort estimate]
  2. [Next action]
  3. ...
```

## Analysis Depths

| Level | Scope | When to Use |
|---|---|---|
| **Quick Scan** | Surface features, positioning, 2-3 key takeaways | "快速看一下这个竞品" |
| **Tactical** | Full 4-mirror analysis, feature-level counters | "分析这个竞品，我们怎么应对" |
| **Strategic** | Deep analysis + market context + long-term strategy | "制定针对X的竞争策略" |

## Source-Specific Tactics

### Open Source Project
1. Stars, forks, contributor activity → community health
2. Issue tracker → what users struggle with, feature requests
3. Architecture from code → technical strengths/weaknesses
4. Release cadence → development velocity

### SaaS / Commercial Product
1. Landing page copy → positioning and value prop
2. Pricing page → target segments and monetization
3. Docs and changelog → feature depth and evolution
4. Reviews (G2, ProductHunt, Reddit) → real user sentiment

### Content / Media Competitor
1. Content themes and cadence → strategy
2. Engagement signals → what resonates
3. Gaps in coverage → your white space
4. Distribution channels → reach and audience

## Guardrails

- **Not espionage**: Only analyze publicly available information.
- **Don't obsess**: Competitive analysis informs strategy, it doesn't define it. Your project's vision comes first.
- **Action > analysis**: Every finding must lead to a concrete action. No "interesting observation" without a "so what."
- **Respect the opponent**: Don't trash-talk competitors. Accurate, professional analysis is more useful than dunking.
- **Time-box it**: Competitive analysis can be an infinite rabbit hole. Set a scope and stick to it.