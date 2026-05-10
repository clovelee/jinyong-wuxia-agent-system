---
name: qiankun-great-shift
description: 乾坤大挪移 (Heaven and Earth Great Shift) — migrates an entire project's architecture from one tech stack to another. Analyzes the source project's patterns, maps them to target-stack equivalents, and executes the migration (structure, config, code patterns, not blind translation). Use when the user asks to "migrate", "port", "rewrite in", "switch from X to Y", "convert this React app to Vue", "move from Express to FastAPI", or any tech-stack transition.
---

# 乾坤大挪移 · Architecture Migration

Move mountains. Shift paradigms. Transplant a project's soul into a new body.

## Philosophy

乾坤大挪移不是逐行翻译代码，而是**理解源项目的架构灵魂，在新栈中重新托生**。这需要理解源项目中每一层设计决策的"为什么"，然后在目标技术栈中找到等价的表达方式——不是字面翻译，而是精神转世。

## When to Trigger

- "把这个项目从 X 迁移到 Y"
- "用 Z 框架重写这个模块"
- "把这个 Python 服务移植到 TypeScript"
- "转换这个项目的技术栈"
- "这个项目用 A 写的，帮我改成 B"

## Core Workflow

### Phase 1: Read the Source's Soul

Before any migration, understand the source project deeply.

**Step 1.1 — Project identity**
Read `README.md`, package manifests, and config files. Answer:
- What does this project do?
- What architectural style does it use (MVC, microservices, monolith, serverless)?
- What are the core dependencies and why were they chosen?

**Step 1.2 — Structural anatomy**
Map the complete file/module structure:
```
src/
├── routes/      → HTTP route handlers
├── models/      → Data models / ORM
├── services/    → Business logic
├── middleware/   → Request pipeline
├── utils/       → Helpers
├── config/      → Configuration
└── tests/       → Test suite
```

For each directory, note:
- What it contains
- What tech-stack-specific patterns it uses
- How tightly coupled it is to the current stack

**Step 1.3 — Dependency audit**
List all external dependencies and categorize:

| Dependency | Role | Stack-Specific? | Target Equivalent |
|---|---|---|---|
| Express | HTTP framework | Yes (Node) | FastAPI / Flask / Gin |
| Sequelize | ORM | Yes (Node) | SQLAlchemy / GORM / Prisma |
| Joi | Validation | Yes (Node) | Pydantic / Zod |
| dotenv | Config | Semi | python-dotenv / built-in |

### Phase 2: Plan the Rebirth

Design the target architecture before writing code.

**Step 2.1 — Structural mapping**

Map each source directory to its target equivalent:

```
Source (Express/Node)     →    Target (FastAPI/Python)
─────────────────────────────────────────────────────
src/routes/               →    app/routers/
src/models/               →    app/models/ (SQLAlchemy)
src/services/             →    app/services/
src/middleware/            →    app/middleware/ (Starlette)
src/utils/                →    app/utils/
src/config/               →    app/config.py
src/tests/                →    tests/
package.json              →    requirements.txt + pyproject.toml
.env                      →    .env
```

**Step 2.2 — Pattern translation table**

For each tech-stack-specific pattern, define the target equivalent:

| Source Pattern (Express) | Target Pattern (FastAPI) |
|---|---|
| `app.get('/path', handler)` | `@router.get('/path')` |
| `req.params.id` | `path_param: str` |
| `req.body` | Pydantic model |
| `next()` middleware | Depends() |
| `res.status(200).json(data)` | Return dict/Pydantic model |
| `try/catch` error handling | HTTPException + exception handlers |
| `process.env.VAR` | `os.getenv('VAR')` or Pydantic Settings |
| Jest test | pytest |
| .eslintrc | ruff/pyproject.toml |

**Step 2.3 — Migration plan**

Present the plan before executing:

```
🏔️ 乾坤大挪移 · Migration Plan

  Source: Express/TypeScript → Target: FastAPI/Python

  Directory mapping:
  src/routes/        → app/routers/
  src/models/        → app/models/
  src/services/      → app/services/
  src/middleware/    → app/dependencies/
  src/utils/         → app/utils/
  src/config/        → app/config.py
  src/tests/         → tests/

  Migration order (by coupling):
  1. Config & utils (low coupling) — foundation files
  2. Models & schemas (medium coupling) — data layer
  3. Services (medium coupling) — business logic
  4. Routes & middleware (high coupling) — API surface
  5. Tests — verify everything

  Estimated scope: ~N files to create/modify

  Proceed?
```

### Phase 3: Execute the Shift

Migrate in order of least-to-most coupling. This minimizes broken dependencies.

**Step 3.1 — Foundation first**
Create the project skeleton:
- `requirements.txt` / `pyproject.toml` / `Cargo.toml`
- Config files
- Directory structure

**Step 3.2 — Layer by layer**
For each layer, in order:
1. Read the source file(s)
2. Translate patterns using the translation table
3. Write the target file(s)
4. Verify: does it reference only already-migrated modules?

**Step 3.3 — Integration check**
After migration:
- Are all imports correct?
- Do the config patterns match?
- Is the test structure intact?
- What's left that needs human review?

### Step 4: Deliver

```
✅ 乾坤大挪移 · Migration Complete

  Source: [stack] → Target: [stack]

  Created:
  - [N] new files
  Modified:
  - [N] existing files

  Key translation decisions:
  - [decision 1 and rationale]
  - [decision 2 and rationale]

  ⚠️ Manual review needed:
  - [file/area] — [reason]
```

## Common Migration Patterns

### Express → FastAPI
- Routes → Routers with decorators
- Middleware → Depends() / middleware
- req/res → function params + return values
- ORM (Sequelize) → SQLAlchemy models
- Validation (Joi/Zod) → Pydantic models

### React → Vue
- Components → SFC (.vue files)
- JSX → `<template>` + `<script setup>`
- Hooks → Composables
- State (Redux/Zustand) → Pinia
- React Router → Vue Router

### REST → GraphQL
- Route handlers → Resolvers
- Route params → GraphQL args
- Response shape → GraphQL type
- Multiple endpoints → Single endpoint

## Guardrails

- **Never blindly translate**: Understand the intent, then express it idiomatically in the target stack.
- **Preserve tests**: Tests are the specification. Migrate and ensure they pass.
- **Flag the unknowns**: If a source pattern has no clean target equivalent, flag it for human review rather than forcing a bad translation.
- **One layer at a time**: Never write a file that depends on code that hasn't been migrated yet.