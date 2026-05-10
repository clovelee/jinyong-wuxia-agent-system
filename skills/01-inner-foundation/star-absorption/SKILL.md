---
name: star-absorption
description: 吸星大法 (Star Absorption Technique). Absorbs patterns, designs, code structures, architectural ideas, and content from any external source (GitHub repos, articles, docs, videos, frameworks, competitor products) and adaptively merges them into the user's own project files. Use when the user says "吸收", "吸星大法", "absorb", "融入我的项目", "融进来", "transfer to my project", or asks to extract the best parts of something external and integrate into their local workspace.
---

# 吸星大法 · Star Absorption Technique

Absorb the essence from any external source and fuse it into your own project.

## Philosophy

像金庸武侠中的吸星大法一样：**不复制，不照搬，而是理解精华 → 消化吸收 → 化为己用**。外部的一切资源——代码框架、设计模式、文章观点、产品架构——都是可以"吸"的内力，最终融入你自己的项目中。

## Core Workflow

Every absorption follows three phases:

```
  探 (Scout)       →       解 (Decode)       →       融 (Fuse)
  Analyze source           Map to target               Write to files
```

### Phase 1: 探 · Scout the Source

Analyze the external source to extract what makes it valuable.

**Step 1.1 — Fetch the source**

Based on source type, use the appropriate method:

| Source Type | Method |
|---|---|
| Web article / doc | `web_fetch` with the URL |
| GitHub repo | `web_fetch` the README, then key source files. Clone only if deep analysis needed. |
| YouTube / B站 | Use `web_fetch` on the page, or if available, fetch transcript. |
| PDF / paper | `read` the file or `web_fetch` the URL |
| Local file / folder | `read` and `exec` with `ls` / `tree` for structure |
| Search-based | `web_search` first, then `web_fetch` the most promising results |

**Step 1.2 — Analyze what's worth absorbing**

Identify the source's "内力" (internal energy):

- **Code/Architecture patterns**: Design patterns, file structure, module organization, naming conventions, API design, error handling, configuration management
- **Framework mechanics**: Agent orchestration, task routing, prompt engineering, memory/context management, tool integration patterns
- **Content/Knowledge**: Core arguments, unique insights, frameworks, mental models, data structures, taxonomies
- **Design/UX patterns**: Layout strategies, interaction patterns, visual hierarchy, information architecture
- **Process/Methodology**: Workflows, decision trees, pipeline designs, testing strategies

Output a concise internal analysis. Do NOT write this as a deliverable — it's thinking material for the next phase.

**Step 1.3 — Rate and prioritize**

For each identified pattern, consider:
- How transferable is this? (universal vs. tightly coupled)
- How valuable would this be for the target project?
- What's the adaptation cost?

Focus on the top 3-5 most transferable, highest-value elements.

### Phase 2: 解 · Decode & Map

Understand the target project deeply, then map source patterns to target context.

**Step 2.1 — Discover the target project**

The target is the current workspace (`{workspace_root_dir}`). If the user specifies a different target, use that.

Read the project's identity files to understand context:
- `README.md` — what the project is about
- `AGENTS.md` — project conventions and rules
- `SOUL.md` / `IDENTITY.md` — personality and tone
- `TOOLS.md` — local tool configurations
- Package files (`package.json`, `requirements.txt`, `Cargo.toml`, etc.) — tech stack

Then explore the directory structure with `ls` / `tree` to understand:
- How is the project organized?
- Where would new patterns naturally fit?
- What files would need modification?

**Step 2.2 — Map source → target**

For each high-value pattern from Phase 1, determine the concrete mapping:

| Source Element | → | Target Location | Adaptation Needed |
|---|---|---|---|
| CrewAI's task delegation pattern | → | `taskflow/` module in my project | Rename concepts, adjust to existing interfaces |
| Article's content framework | → | New `references/framework.md` | Rewrite in project's voice, add project-specific examples |
| React component patterns | → | `components/` directory | Adjust to existing design system |

**Crucial rules:**
- Respect the target project's existing conventions. Don't force-fit.
- If a pattern conflicts with existing code, prefer adaptation over replacement.
- When in doubt, create a new file rather than overwriting existing ones.
- Always explain your mapping reasoning before writing.

**Step 2.3 — Confirm with the user (when needed)**

If the mapping involves significant changes, present a brief summary before executing:

```
📋 Absorption Plan:
  Source: CrewAI v0.8 → Target: SALT_QUEEN_STUDIO_MAX

  🟢 Will absorb:
  1. Hierarchical task delegation → update taskflow/orchestrator.ts
  2. Tool registry pattern → create tools/registry.ts
  3. Memory context windowing → add context-window.ts to utils/

  ⚠️ Requires attention:
  - Existing taskflow/dispatcher.ts will be refactored (backup first)

  Proceed?
```

For straightforward absorptions (adding new files, minor enhancements), skip confirmation and proceed directly.

### Phase 3: 融 · Fuse into Files

Execute the mapped changes into the target project files.

**Step 3.1 — Write/update files**

Use `write` for new files, `edit` for targeted changes to existing files. Follow these rules:

- **New files**: Place in the most logical directory based on the project structure discovered in Phase 2.
- **Existing file edits**: Use the smallest possible `edit` operations. Prefer adding new sections/blocks over rewriting large portions.
- **Consistency**: Match the target project's code style, indentation, naming conventions, and comment style.
- **Documentation**: Add comments explaining what was absorbed from where, so future readers understand the origin.

**Step 3.2 — Integration check**

After writing, verify:
- Does the new code reference existing modules correctly?
- Are imports/exports consistent with the project's structure?
- Would the project still build/run?
- Is the change self-contained and clear?

If adding code that depends on non-existent modules, either create those too or note the dependency clearly.

**Step 3.3 — Summarize**

End with a concise summary:

```
✅ 吸星大法完成 · Absorption Complete

  Source: [what was absorbed, with link/reference]
  Absorbed:
  - [element 1] → [target file] — [what it adds]
  - [element 2] → [target file] — [what it adds]

  Next steps (if any):
  - [integration note / dependency / manual step]
```

## Depth Levels

The absorption depth is determined by the user's prompt, not hardcoded. Adapt accordingly:

| Level | Trigger phrases | Behavior |
|---|---|---|
| **Light** | "看看", "了解下", "有什么好的" | Phase 1 only. Produce analysis, don't write files. |
| **Medium** | "吸收", "融入", "absorb", "吸星大法" | Full 3-phase. Focus on new files and safe additions. |
| **Deep** | "深度吸收", "全面融入", "重写", "merge into" | Full 3-phase. Will refactor existing files, restructure code. Confirm before destructive changes. |

## Source-Specific Tactics

### GitHub Repositories

1. Fetch README first — it usually explains architecture and key design decisions
2. Explore directory structure from the repo page or clone
3. Identify the "core" files (entry points, main modules, config)
4. Focus on the patterns, not the implementation details
5. If the repo has a `CONTRIBUTING.md` or `ARCHITECTURE.md`, read those

### Articles & Documentation

1. Extract the core thesis and supporting arguments
2. Identify frameworks, taxonomies, or mental models presented
3. Map concepts to project-relevant terminology
4. Transform into reference docs, strategy files, or code comments

### Videos & Talks

1. Fetch description and transcript if available
2. Extract key timestamps and ideas
3. Structure into written notes or reference docs

### Competitor / Framework Analysis

1. Focus on "what makes this good" rather than "what does this do"
2. Map their solutions to problems your project also faces
3. Adapt the approach, not the implementation

## Guardrails

- **Don't absorb blindly**: Not everything good in the source is good for the target. Use judgment.
- **Preserve project identity**: Don't overwrite AGENTS.md, SOUL.md, or README.md unless explicitly asked.
- **One source at a time**: If the user provides multiple sources, absorb them sequentially, not in parallel.
- **Cite the source**: Always note where insights/patterns came from in comments or documentation.
- **Be reversible**: Changes should be clear enough that the user can undo them manually if needed.