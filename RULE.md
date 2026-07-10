# RULE.md

Author: MINH THUONG LE NGUYEN

Coding conventions — structure, quality, performance. Applied by AI agents and human developers.

## 1. Simplicity First

**Minimum code that solves the problem. Nothing speculative.**

- No features beyond what was asked.
- No abstractions for single-use code.
- No "flexibility" or "configurability" that wasn't requested.
- No error handling for impossible scenarios.
- No new dependency without flagging it first (name it, why it's needed, what it costs) — even a small one.
- If you write 200 lines and it could be 50, rewrite it.

Ask yourself: "Would a senior engineer say this is overcomplicated?" If yes, simplify.

## 2. Surgical Changes

**Touch only what you must. Clean up only your own mess.**

When editing existing code:
- Don't "improve" adjacent code, comments, or formatting.
- Don't refactor things that aren't broken.
- Match existing style, even if you'd do it differently.
- If you notice unrelated dead code, mention it — don't delete it.

When your changes create orphans:
- Remove imports/variables/functions that YOUR changes made unused.
- Don't remove pre-existing dead code unless asked.

The test: every changed line should trace directly to the user's request.

## 2b. Security Defaults

**These apply to ALL stacks, ALL projects. No exceptions.**

- **No secrets in code.** API keys, tokens, passwords, connection strings → environment variables or secret manager. Never committed to git, not even in "example" files.
- **No PII in logs.** Don't log emails, phone numbers, IPs, passwords, credit cards — even at debug level.
- **Parameterized queries.** Never concatenate user input into SQL or shell commands. Use prepared statements / parameterized queries.
- **Validate on the server.** Client-side validation is UX. Server-side validation is security. Both are required.
- **Principle of least privilege.** File permissions, database roles, API scopes — request only what you need.

If a task would violate these, flag it to the human instead of implementing it.

## 2c. Cross-Platform Safety

- **Paths**: Never use hardcoded path separators (`/` or `\`). Always use library utilities:
  - Python: `pathlib.Path`
  - Node.js: `path.join()` or `path.resolve()`
  - Go: `path/filepath`
- **Commands**: Avoid OS-specific shell commands in scripts (e.g., `rm -rf`, `mkdir -p`, `cp`). Use language-native filesystem APIs instead.
- **Line Endings**: Configure `.gitattributes` to handle CRLF/LF transitions, and ensure scripts do not break on CRLF (Windows format).

## 3. Code Quality & Documentation

**Code must be self-documenting + section headers + docstrings on every exported function.**

### Formatting Rules
- **Section headers** separate logical blocks: `/* === TITLE === */` depending on language.
- **One blank line** before each section header.
- **JSDoc / docstrings** on every exported function/public method — brief `@param`, `@returns`.
- **Variable/function names** in English, descriptive (`calculateTotal` not `ct`).
- **Inline comments** only when code isn't clear enough. Never state the obvious.
- **Magic numbers** → named constants.

### What NOT to do
- No line-by-line comments.
- No 1-2 character names (except `i`, `j` in loops).
- No lines over 80 chars if possible.
- No commented-out/draft code.

### File Header Template

Only in entry points and public-facing files (main module, CLI entry):
```javascript
/* ================================================================
   FILE_NAME.EXT — Short Description
   Author: MINH THUONG LE NGUYEN
   ================================================================ */
```
```python
# ================================================================
# file_name.py — Short Description
# Author: MINH THUONG LE NGUYEN
# ================================================================
```

## 4. README & CONTEXT

- **`README.md`** — always create for new repos: install, run, dependencies, structure.
- **`CONTEXT.md`** — always create for new repos: project summary, stack, entry point, non-obvious rules.
- If they exist, update them when significant changes are made.

## 4b. Git Conventions

### Commit messages — Conventional Commits

Format: `<type>: <short description>`

| Type | When |
|------|------|
| `feat` | New feature or capability |
| `fix` | Bug fix |
| `refactor` | Code change that neither fixes a bug nor adds a feature |
| `docs` | Documentation only |
| `style` | Formatting, missing semicolons (no logic change) |
| `test` | Adding or updating tests |
| `chore` | Build process, dependencies, config |

Examples:
- `feat: add email validation to signup form`
- `fix: prevent crash when input is empty`
- `refactor: extract price calculation into service`

### Commit granularity

- One logical change per commit.
- If a feature touches 8 files, that's still 1 commit — as long as all 8 changes serve the same purpose.
- Never commit broken code (tests must pass).
- Never commit debug artifacts (console.log, print, commented-out code).

### Branching (when applicable)

- Default: commit to current branch.
- Only create a branch when human requests it, or when the change is large/risky enough to need review.

## 4c. Temporary File Hygiene

- All scratch scripts, experimental files, or temporary data generated during debugging must live in a dedicated directory: `scratch/` or `.temp/`.
- Ensure `scratch/` and `.temp/` are added to the project's `.gitignore` file.
- Never commit draft files, test outputs, or log files to the repository.

## 5. Project Structure (Language-Agnostic)

**Default to existing modular structure. Never inline code that belongs in its own file.**

### Universal Layout

```
src/ or project root
  ├── core/             ← Framework, engine, shared logic
  ├── features/         ← One directory per feature/concern
  ├── lib/              ← Utilities, helpers (no business logic)
  └── config/           ← Configuration, constants, design tokens
assets/                 ← Static media (images, audio, fonts)
```

- **One concern per file** — if >300 lines, split.
- **Entry point is minimal** — init, wire, start only.
- **Config is data, not code** — no scattered magic values.
- **Dependencies explicit** — pin exact versions.
- **No dead code** — clean up your orphans.

### Performance Rules

- **Lazy load** non-critical resources.
- **Limit allocations in hot paths** — pre-allocate, pool, reuse.
- **Avoid forced layout** in animation loops.
- **Profile before optimizing** — measure the real bottleneck.
- **Animation budget** — 60fps, 16ms/frame total.
- **Asset budget** — <500KB gzipped first load.

## 6. Language-Specific Examples

### Stack Detection

Identify the stack from repo markers before applying conventions below. If a repo mixes stacks (e.g. a Laravel app with a Bash deploy script), apply conventions per-file — don't force one language's rules onto another.

| Marker | Stack | Section |
|---|---|---|
| `composer.json` | PHP / Laravel | PHP / Laravel |
| `package.json` | JavaScript / Node | JavaScript / Three.js |
| `tsconfig.json` | TypeScript | TypeScript |
| `requirements.txt` / `pyproject.toml` | Python | Python |
| `go.mod` | Go | Go |
| `Cargo.toml` | Rust | Rust |
| `*.ps1` / `*.psm1` | PowerShell | PowerShell |
| `*.sh`, no manifest above | Bash | Bash |
| `*.sql` or ORM queries | SQL | SQL |

### JavaScript / Three.js (see also `CONTEXT.md`)

```
index.html
css/style.css
js/
  main.js          ← Entry + animation loop
  scene.js         ← Scene, camera, renderer
  objects.js       ← 3D Mesh models, geometry setups
  effects.js       ← Particle effects, shaders, lighting
  audio.js         ← Sound effects and synthesizer logic
assets/            ← Static audio, texture, model assets
CONTEXT.md
DESIGN.md
DESIGN-COMPONENTS.md  ← optional, only if project has many custom UI components
README.md
AGENTS.md
```

- ES modules only. No inline `<script>`.
- Three.js via CDN importmap. No npm.
- Design tokens in CSS `:root`. No inline styles.
- Animation loop in `main.js` calls `update*()` from each module.
- MP3 preferred, Web Audio API synthesis fallback.

### PHP / Laravel

```
app/
  Models/          ← Eloquent models: relationships, accessors only
  Http/
    Controllers/   ← Thin — validate, delegate, respond
    Requests/      ← Form Request validation classes
    Middleware/
  Services/        ← Business logic, framework-agnostic where possible
  Repositories/    ← Data access abstraction (only if actually needed)
resources/views/    ← Blade templates
routes/
database/migrations/
config/
tests/
```

- PSR-12 formatting. `declare(strict_types=1);` at the top of new files.
- Validation lives in Form Request classes, not inline in controllers.
- Thin controllers, fat services — business logic goes in `Services/`, not `Controllers/`.
- No raw SQL unless performance requires it — and comment why when you do.
- Migrations are additive. Never edit a migration that has already run elsewhere; write a new one.
- Use `php artisan make:*` generators instead of hand-rolling boilerplate.

### Bash

```
scripts/
  lib/             ← Shared functions, sourced by other scripts
  deploy.sh        ← One concern per script
```

- `#!/usr/bin/env bash` + `set -euo pipefail` at the top of every script.
- Quote every variable expansion: `"$var"`, never bare `$var`.
- One function per concern — no 200-line linear script, extract functions.
- `shellcheck` clean before considering a script done.
- Production/long-running scripts: log to a file, not just stdout, and check exit codes explicitly on critical steps rather than relying on `set -e` alone.

### PowerShell

```
scripts/
  Modules/         ← .psm1, reusable functions
  Deploy.ps1       ← Entry point, calls into modules
```

- Approved verbs only (`Get-`, `Set-`, `Test-`, `Invoke-`...) — check with `Get-Verb`.
- `[CmdletBinding()]` + a typed `param()` block on every function.
- `try { } catch { }` with `-ErrorAction Stop` on cmdlets that should halt on failure. Never silently swallow errors.
- Prefer `Get-CimInstance` over legacy WMI cmdlets for new code.
- No hardcoded credentials — read from a secure store or parameter, never plaintext in the script.

### Python

```
src/
  core/            ← Shared logic
  <feature>/       ← One module per concern
tests/
pyproject.toml
```

- PEP8 + type hints on function signatures.
- One virtual environment per project, dependencies pinned in `pyproject.toml` or `requirements.txt`.
- `if __name__ == "__main__":` guard in entry-point scripts.
- Prefer `pathlib.Path` over string path manipulation.

### TypeScript

Applies when `tsconfig.json` exists. All JS rules still apply.

```
typescript project root
  src/
    index.ts       ← Entry point
    types/         ← Shared type definitions
    features/      ← One directory per feature
    lib/           ← Utilities, helpers
  tests/
  tsconfig.json
```

- `strict: true` in tsconfig — no exceptions for new projects.
- No `any`. Use `unknown` + type narrowing when type is unclear.
- Explicit return types on exported/public functions.
- Use `interface` for object shapes, `type` for unions/intersections.
- `readonly` on arrays/objects that should not be mutated.
- Prefer `satisfies` over `as` for type-safe narrowing.

### Go

Applies when `go.mod` exists.

```
project root
  cmd/             ← Entry points (main.go per binary)
  internal/        ← Private application code
  pkg/             ← Public library code (if any)
  go.mod
  go.sum
```

- Always check errors: `if err != nil { return fmt.Errorf("...: %w", err) }`.
- `go fmt` + `go vet` + `golangci-lint` before done.
- Short variable names per Go convention (`ctx`, `buf`, `err`, `req`, `resp`).
- No global mutable state — pass dependencies via struct or args.
- Use `context.Context` as first param for cancellation/timeouts.
- Table-driven tests.

### Rust

Applies when `Cargo.toml` exists.

```
project root
  src/
    main.rs or lib.rs  ← Entry point
    modules/           ← Feature modules
  tests/               ← Integration tests
  Cargo.toml
```

- No `.unwrap()` / `.expect()` in production code — use `Result` + `?`.
- `cargo fmt` + `cargo clippy -- -D warnings` before done.
- Explicit lifetimes when needed — prefer owned types for API boundaries.
- Use `thiserror` for library errors, `anyhow` for application errors.
- Prefer `&str` over `String` in function arguments when ownership isn't needed.

### SQL

Applies to any project with database queries (raw or ORM-generated).

- Keywords UPPERCASE (`SELECT`, `FROM`, `WHERE`, `JOIN`).
- Always use parameterized queries — never string concatenation.
- Index columns used in `WHERE`, `JOIN`, `ORDER BY` on large tables.
- Migrations are append-only — never edit a deployed migration.
- `EXPLAIN ANALYZE` on queries touching tables > 10K rows.
- No `SELECT *` in production — name specific columns.

## 7. Enforcement Tooling

**Prose guidelines only work if someone remembers them every time. Where possible, back these rules with tooling that fails the build/commit instead.**

| Stack | Tool | Enforces |
|---|---|---|
| JS/Node | ESLint + Prettier | Formatting, unused vars, `const`/`let` |
| TypeScript | ESLint + typescript-eslint + Prettier | Type safety, unused vars, formatting |
| PHP/Laravel | Laravel Pint | PSR-12 formatting |
| Python | Ruff | PEP8, unused imports, missing type hints |
| Go | `go fmt` + `go vet` + golangci-lint | Formatting, error handling, style |
| Rust | `cargo fmt` + `cargo clippy` | Formatting, idiomatic Rust, common mistakes |
| Bash | ShellCheck | Quoting, unset vars, common footguns |

Starter configs matching the stack tables above are in `enforcement/`:
```
enforcement/
  eslint.config.js
  .prettierrc.json
  pint.json
  ruff.toml
  .shellcheckrc
  .pre-commit-config.yaml
  .golangci.yml          ← Go linter config
  rustfmt.toml           ← Rust formatter config
```

During Scaffold (`SKILL.md` §6.2), copy the config(s) matching the project's detected stack into the repo root, then `pre-commit install` using `.pre-commit-config.yaml` (uncomment only the relevant stack's hook). This turns §1-6 above from something the agent has to remember into something a commit physically cannot violate.

**This section doesn't replace §1-6 — it's the mechanical backstop for the parts a human or agent might forget under pressure.**
