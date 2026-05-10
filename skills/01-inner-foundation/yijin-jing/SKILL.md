---
name: yijin-jing
description: "易筋经 (Yi Jin Jing) — the Muscle/Tendon Change Classic. Self-optimization technique that scans the user's project for improvement opportunities - code quality, structure, documentation, performance, and maintainability. Diagnoses weaknesses and executes targeted improvements. Use when the user asks to optimize, refactor, clean up, improve code quality, audit, or wants a periodic health check of their codebase."
---

# 易筋经 · Project Self-Optimization

Wash the marrow. Strengthen the tendons. Transform your project from the inside out.

## Philosophy

易筋经是内功心法——不是对外攻击，而是**由内而外地强化自身**。通过定期审视项目的每一块"筋骨"（代码结构、依赖关系、文档质量、性能表现），发现薄弱环节，精准施治。这是没有对手时的修炼。

## When to Trigger

- "优化一下我的项目"
- "检查代码质量"
- "重构这部分代码"
- "项目有哪些可以改进的？"
- "clean up the codebase"
- "code review my project"
- "audit the project"

## Core Workflow

### Phase 1: Pulse Diagnosis — 望闻问切

Scan the project across multiple dimensions simultaneously.

**Step 1.1 — Structure scan**
```
Directory structure → Is it logical? Are modules well-organized?
File sizes → Any god files (>500 lines)? Any empty/dead files?
Naming → Consistent conventions? Clear and searchable names?
Coupling → Are modules loosely coupled? Circular dependencies?
```

Use `ls`, `tree`, `find`, and `grep` to gather structural data.

**Step 1.2 — Code quality scan**
Look for common issues:
- **Dead code**: Unused functions, commented-out blocks, unreachable branches
- **Duplication**: Repeated logic across files
- **Complexity**: Overly nested conditions, long functions, god objects
- **Error handling**: Missing try/catch, swallowed errors, no validation
- **Type safety**: `any` types (TS), missing type hints (Python), raw pointers (Rust)
- **Magic numbers/strings**: Hardcoded values without explanation

**Step 1.3 — Dependency scan**
- Outdated packages (check package.json/requirements.txt)
- Unused dependencies
- Overly heavy dependencies (could a lighter alternative work?)
- Security vulnerabilities in deps

**Step 1.4 — Documentation scan**
- Missing README sections
- Undocumented public APIs
- Stale comments (say one thing, code does another)
- Missing inline docs for complex logic

**Step 1.5 — Configuration scan**
- Secrets in code (.env but committed?)
- Hardcoded environment-specific values
- Missing default configs
- Inconsistent config patterns across environments

### Phase 2: Diagnosis — 辨证论治

Categorize findings by severity and effort:

```
🏥 易筋经 · Health Report

  Critical (fix now):
  - [Finding] — impact: [what breaks] — file: [location]

  Important (fix this sprint):
  - [Finding] — impact: [what degrades] — file: [location]

  Nice-to-have (when time allows):
  - [Finding] — impact: [what could be better] — file: [location]
```

For each finding, estimate:
- **Impact**: What's the cost of NOT fixing this?
- **Effort**: Small (minutes), Medium (hours), Large (days)
- **Risk**: Safe to auto-fix, or needs human review?

### Phase 3: Treatment — 对症下药

Execute fixes in priority order. For each fix:

**Auto-fixable (just do it):**
- Remove dead code
- Format/style consistency
- Add missing type annotations
- Update outdated comments
- Remove unused imports
- Fix simple naming issues

**Semi-auto (do it, but flag for review):**
- Extract duplicated logic into shared functions
- Break up large functions (>50 lines)
- Add error handling
- Restructure deeply nested conditions
- Update dependency versions (non-breaking)

**Manual-only (describe, don't execute):**
- Architectural restructuring
- Breaking dependency changes
- Database schema changes
- Security-sensitive changes
- Anything that changes public API behavior

### Phase 4: Strengthening — 固本培元

After fixes, suggest preventive measures:

```
🛡️ Prevention Plan:
  - Add linting rule for [pattern that caused issues]
  - Add test for [area that was broken]
  - Document [decision that was unclear]
  - Set up [automation that would catch this]
```

## Quick Check (Light Mode)

For a fast pulse check, run these diagnostics:

```bash
# Find largest files (potential god objects)
find . -name "*.ts" -o -name "*.py" -o -name "*.js" | xargs wc -l | sort -rn | head -10

# Find TODO/FIXME/HACK comments
grep -rn "TODO\|FIXME\|HACK\|XXX" --include="*.ts" --include="*.py" .

# Check for uncommitted changes
git status --short

# Find files not imported by anything (potential dead code)
# (language-specific; adapt as needed)
```

Present as: "Top 3 quick wins you can do right now."

## Common Ailments & Remedies

| Symptom | Diagnosis | Treatment |
|---|---|---|
| File >500 lines | God object | Split into modules by concern |
| Same logic in 3+ places | Duplication | Extract shared function/class |
| Deeply nested if/else | Complexity | Early returns, guard clauses, strategy pattern |
| `// TODO` from 6 months ago | Abandoned plan | Either do it or delete the comment |
| `console.log` in production code | Debug artifact | Remove or replace with proper logging |
| `any` type everywhere (TS) | Type gaps | Add proper interfaces/types |
| `except: pass` (Python) | Swallowed errors | Log or re-raise appropriately |
| 10+ params in function | Interface bloat | Use config object / builder pattern |
| Circular imports | Coupling | Extract shared interface, dependency inversion |

## Guardrails

- **Do no harm**: Don't change behavior during refactoring. Pure structural improvements only.
- **One fix, one commit**: Keep changes atomic so they're easy to review and revert.
- **Don't gold-plate**: Fix real problems, not theoretical ones. "It works but could be prettier" is not a diagnosis.
- **Respect the project's style**: Match existing conventions, even if they're not your preference.
- **Test after fixing**: If tests exist, run them after changes. If not, note that tests would help.
- **Not all at once**: Don't try to fix everything in one session. Prioritize and batch sensibly.