---
name: lingbo-weibu
description: 凌波微步 (Lingbo Weibu) — swiftly navigates and maps complex project structures. Traces dependencies, locates relevant files, maps data/control flow across modules, and builds a mental model of any codebase in seconds. Use when the user needs to "find where X is implemented", "trace this call chain", "map the project structure", "understand how modules connect", or needs rapid orientation in an unfamiliar codebase.
---

# 凌波微步 · Swift Project Navigation

Move through any codebase like wind through bamboo — light, fast, untraceable.

## Philosophy

凌波微步不是跑得快，而是**每一步都踩在最关键的点上**。面对一个陌生的项目，不逐行阅读，而是跳跃式地追踪信号——入口 → 核心模块 → 关键依赖 → 数据流向——在最短时间内建立全局心智模型。

## When to Trigger

- "这个功能在哪里实现的？"
- "追踪这个调用链"
- "帮我理清这个项目的结构"
- "这个模块依赖了哪些东西？"
- "从 A 到 B 的数据流是怎样的？"
- User drops into an unfamiliar project and needs quick orientation

## Core Workflow

### Step 1: Establish the Lay of the Land

Start with a high-level scan:

```bash
# Get the big picture
ls -la                    # Root structure
tree -L 2 -I 'node_modules|.git|dist|build'  # Directory tree (if tree available)
```

Read identity files for context:
- `README.md` — project purpose, setup, architecture overview
- `package.json` / `Cargo.toml` / `requirements.txt` — tech stack, entry points, scripts
- `AGENTS.md` / `CONTRIBUTING.md` — conventions, rules

This step should take <30 seconds. The goal is a rough mental map, not deep understanding.

### Step 2: Follow the Trail

Based on what the user is looking for, trace selectively:

**Finding a feature/function:**
```
Entry point (main/index) → imports → the target module → its dependencies
```
Use `grep` for function/class names, then follow imports upward.

**Tracing a call chain:**
```
Caller → callee → callee's callee → ... → leaf
```
Read only the relevant function signatures and call sites. Skip implementation details unless asked.

**Mapping module dependencies:**
```
Module A imports [B, C, D] → B imports [E] → C imports [F, G] → ...
```
Focus on `import`/`require` statements. Build a dependency graph in mind.

**Understanding data flow:**
```
Input → Transform → Store → Retrieve → Output
```
Trace variable usage, function parameters, and return types across the chain.

### Step 3: Deliver the Map

Present findings as a structured summary:

```
🗺️ 凌波微步 · Navigation Report

  Target: [what was being traced]
  Path: Entry → Module A → Module B → Target

  Key findings:
  - [finding 1]
  - [finding 2]

  Related files:
  - src/core/handler.ts — main logic
  - src/utils/helper.ts — utility used by handler
  - config/default.ts — configuration

  Suggestions:
  - [optional: improvement or note]
```

## Navigation Patterns

### Pattern: Find Implementation
> "Where is authentication handled?"

1. Search for keywords: `grep -r "auth" --include="*.ts" src/`
2. Find the entry point (middleware, hook, or dedicated module)
3. Trace from entry to the actual auth logic
4. Report: file + line + brief description of what it does

### Pattern: Trace Bug Source
> "Why does X break when Y happens?"

1. Start from the error or symptom
2. Trace backward through the call stack
3. At each hop, check: "Could this cause the issue?"
4. Narrow down to the root cause file + line

### Pattern: Dependency Audit
> "What does this project depend on?"

1. Read the package manifest
2. Categorize: runtime vs dev, core vs utility
3. Flag: outdated versions, security concerns, unused deps
4. Present as a categorized list

### Pattern: Architecture Overview
> "Explain how this project is structured"

1. Top-level directory scan
2. Map each directory to its role (models, views, controllers, utils, config, etc.)
3. Identify the architectural pattern (MVC, microservices, monorepo, etc.)
4. Draw connections between layers

## Guardrails

- **Speed over depth**: This skill is for quick navigation. If deep analysis is needed, follow up with normal reading.
- **Don't read everything**: Selectively read only files on the trail. Resist the urge to understand every detail.
- **Use grep aggressively**: For finding specific things, `grep` is faster than reading files one by one.
- **Report, don't modify**: 凌波微步 is a scouting technique. Don't change files unless explicitly asked.