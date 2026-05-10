---
name: six-meridians-sword
description: "六脉神剑 (Six Meridians Sword) — processes multiple external sources in parallel, then synthesizes findings into unified insights. Six analytical 'swords' (perspectives) slice through each source - architecture, design, data, process, strategy, and innovation. Use when the user provides multiple URLs/files/repos and asks to compare, contrast, synthesize, find common patterns, or analyze all these together."
---

# 六脉神剑 · Six-Perspective Parallel Analysis

Six swords, one target. Analyze multiple sources through six lenses simultaneously, then weave the threads into a unified insight.

## Philosophy

六脉神剑的精髓不在于同时打六剑，而在于**每一剑看同一个东西的不同面**。面对多个来源时，不是逐一分析再拼凑，而是用六种视角同时切入所有来源，找到它们之间的共鸣、冲突和空白。

## When to Trigger

- "帮我同时分析这几个库/框架，对比一下"
- "把这几个竞品一起分析了"
- "这几个文章讲了类似的东西，帮我归纳"
- "对比这几个方案的优劣"
- Multiple URLs/links provided with a request to compare/synthesize

## The Six Swords (Analytical Lenses)

Every source is examined through these six perspectives:

| Sword | Perspective | Questions |
|---|---|---|
| **少商剑** (Architecture) | Structure & Organization | How is it built? What's the architecture pattern? Module organization? |
| **商阳剑** (Design) | Patterns & Aesthetics | What design patterns are used? Code style? API design? Naming? |
| **中冲剑** (Data) | Information Flow | How does data move? State management? Storage? Transformation? |
| **关冲剑** (Process) | Workflows & Pipelines | What's the workflow? Build/deploy process? Development cycle? |
| **少冲剑** (Strategy) | Decisions & Tradeoffs | What choices were made and why? What did they optimize for? |
| **少泽剑** (Innovation) | Novelty & Edge | What's unique? What's surprising? What could be improved or combined? |

## Core Workflow

### Step 1: Gather All Sources

Fetch all sources in parallel where possible. Use `web_fetch` for URLs, `read` for local files.

For each source, capture:
- URL / path
- Type (repo, article, docs, video, etc.)
- Brief description

### Step 2: Run the Six Swords

For each source, apply all six perspectives. The depth depends on the number of sources:

| # Sources | Per-Source Depth |
|---|---|
| 2-3 | Full six-sword analysis for each |
| 4-6 | Pick the 3-4 most relevant swords per source |
| 7+ | Use only architecture + strategy + innovation |

**Format internally as a matrix:**

```
           | 少商(Arch) | 商阳(Design) | 中冲(Data) | 关冲(Process) | 少冲(Strategy) | 少泽(Innovation)
Source A   | ...        | ...          | ...        | ...           | ...             | ...
Source B   | ...        | ...          | ...        | ...           | ...             | ...
Source C   | ...        | ...          | ...        | ...           | ...             | ...
```

### Step 3: Cross-Source Synthesis

After individual analysis, look for patterns across sources:

**Convergence** — What do they all agree on?
> "All three frameworks use middleware-based request handling."

**Divergence** — Where do they differ?
> "Framework A prioritizes developer experience, B prioritizes performance, C prioritizes ecosystem."

**Whitespace** — What's missing from all of them?
> "None of them handle real-time collaboration natively."

**Combinatorial** — What happens if we merge the best parts?
> "A's middleware pattern + B's performance model + C's plugin system = ideal solution."

### Step 4: Deliver the Synthesis

```
⚔️ 六脉神剑 · Synthesis Report

  Sources analyzed: [N] sources

  🔴 Convergence (shared patterns):
  - [pattern 1 — present in X/N sources]
  - [pattern 2 — present in Y/N sources]

  🔵 Divergence (key differences):
  - [dimension]: Source A does X, Source B does Y, Source C does Z

  ⚪ Whitespace (gaps & opportunities):
  - [gap 1]
  - [gap 2]

  🟡 Recommended Synthesis:
  - [combined insight or recommendation]

  Per-source details: [brief appendix or reference to notes]
```

## When to Skip the Full Framework

Not every multi-source query needs all six swords:

- **Quick comparison** ("which is better?") → 少冲 (Strategy) + 少泽 (Innovation) only
- **Technical deep-dive** → 少商 (Arch) + 商阳 (Design) + 中冲 (Data)
- **Process evaluation** → 关冲 (Process) + 少冲 (Strategy)

Adapt the depth to the user's stated or implied need.

## Guardrails

- **Parallel first**: Fetch sources in parallel whenever possible.
- **Quality over completeness**: If sources are too many (>5), focus the analysis rather than doing shallow coverage of everything.
- **Be opinionated at the end**: After neutral analysis, the synthesis should include actionable recommendations.
- **Cite every source**: Each claim should be traceable to a specific source.