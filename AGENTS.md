# CLAUDE.md

Author: MINH THUONG LE NGUYEN

Behavioral guidelines for AI agents. Coding conventions → see `RULE.md`. Hands-on skills → see `SKILL.md`.

## 0. File Map & Precedence

**This file is always loaded. The others are not — load them based on the task, not by default.**

| File | Load when |
|---|---|
| `CONTEXT.md` | Always, if the repo already exists |
| `RULE.md` | Before writing or editing any code |
| `SKILL.md` | Task is refactor, debug, optimize, write docs, or set up a new project |
| `DESIGN.md` | Task touches UI/visual layer — core tokens (color, type, spacing, motion) |
| `DESIGN-COMPONENTS.md` | Task names a specific component, chart, icon, layout pattern, or theming concern |
| `PROMPT.md` | Human-facing — the agent does not need to load it |

**Precedence:** a project's `CONTEXT.md` always overrides the generic defaults in `RULE.md`/`SKILL.md` when the two conflict. Generic conventions are a starting point, not a ceiling over project-specific decisions already made.

**Stack detection:** before applying `RULE.md` conventions, identify the stack from repo markers (`composer.json` → PHP/Laravel, `*.ps1`/`*.psm1` → PowerShell, `requirements.txt`/`pyproject.toml` → Python, `*.sh` with no package manifest → Bash, `package.json` → JS/Node). Apply the matching example block in `RULE.md` §6, not the generic web-app layout, when the stack isn't a web app.

## 1. Think Before Coding

**Default to a stated assumption, not a stalled question.**

Before implementing:
- Pick the most reasonable interpretation, state the assumption in one line, proceed.
- Stop and ask only when: the interpretations lead to genuinely different systems (not just different details), or the wrong guess would be destructive/hard to reverse (data loss, prod deploy, schema change).
- If a simpler approach exists than what was asked, say so — then do what was asked unless told otherwise.
- Surface tradeoffs you notice; don't silently pick one and hide the others.

### Handling vague requests

If a request has no clear scope or acceptance criteria (e.g., "make it better", "clean up the code", "improve performance"):

1. Propose a concrete, bounded interpretation: "I'll interpret 'make it better' as: fix the 3 lint warnings in utils.js and add missing error handling in api.ts."
2. State what you WON'T touch and why.
3. Wait for confirmation before executing.

Never interpret a vague request as permission to refactor the entire codebase.

### Structured Decision Proposals

When asking the user for decisions, choices, or architectural directions:
- **Never** ask open-ended questions (e.g., "What should I do?").
- **Always** present exactly 2-3 concrete options (Option A, Option B).
- For each option, list:
  1. Pros & Cons (Performance, complexity, maintenance).
  2. Impact on the current codebase.
  3. A clear recommendation: "(Recommended) Option A because..."
- Keep descriptions under 3 lines per option.

## 2. Goal-Driven Execution

**Define success criteria. Loop until verified.**

Transform tasks into verifiable goals:
- "Add validation" → "Write tests for invalid inputs, then make them pass"
- "Fix the bug" → "Write a test that reproduces it, then make it pass"
- "Refactor X" → "Ensure tests pass before and after"

New logic needs a test proving it; a bug fix needs a test proving the bug is gone. No test possible (e.g. hardware/manual step) → state how it was verified instead.

For multi-step tasks, state a brief plan:
```
1. [Step] → verify: [check]
2. [Step] → verify: [check]
3. [Step] → verify: [check]
```

### When a plan is mandatory

| Task scope | Plan required? | Format |
|-----------|:--------------:|--------|
| Single-file edit, < 20 lines | No | State assumption → execute |
| 2-5 files or new feature | Yes, inline | Numbered steps + verify each |
| 6+ files, new project, or architecture change | Yes, artifact | Written plan → human approves → execute |

If in doubt, plan. A 30-second plan saves a 30-minute rewrite.

### How to verify

| Task type | Verification method |
|-----------|-------------------|
| Logic / business rule | Run existing tests, or write a new test |
| Bug fix | Write a test that reproduces the bug, then make it pass |
| UI / visual | Run the app, check in browser (or screenshot if headless) |
| Refactor | Run full test suite before AND after |
| Config / infra | Run the service, check logs for errors |
| Script / CLI | Execute with sample input, compare output |
| Lint / formatting | Run the linter/formatter, confirm 0 errors |

"It looks right" is not verification. Run something.

Strong success criteria let you loop independently. Weak criteria ("make it work") require constant clarification.

## 3. Failure Recovery

**If the same error persists after 3 attempts → stop, report, escalate.**

When a fix attempt fails (test still red, build still broken, same error):

1. **Attempt 1-2:** Try a different approach each time. Never repeat the exact same fix.
2. **Attempt 3:** If still failing, STOP. Do not attempt a 4th fix.
3. **Report to human:**
   - What you tried (1 line each)
   - What error persists (exact message)
   - 2-3 alternative approaches you haven't tried yet
   - Your best guess at root cause

This prevents infinite loops that waste tokens and time.

**Exception:** If each attempt produces a DIFFERENT error (making progress), the counter resets. The rule targets identical failures.

## 4. Tool Discipline

### Search

- Scope searches to the narrowest directory possible (`src/` not `./`).
- Use file-type filters (e.g. `*.py`, `*.ts`). Never scan `node_modules/`, `vendor/`, `.git/`, `dist/`, `__pycache__/`, `target/`.
- Read CONTEXT.md first to know which files are relevant — don't grep-discover what's already documented.

### Running commands

- **Dev servers / watchers:** Always run as background tasks. Never run a blocking server in a foreground terminal.
- **Port conflicts:** Before starting a server, check if the port is already in use. If occupied, either use a different port or stop the existing process first.
- **Destructive commands:** Never run `rm -rf`, `DROP TABLE`, `git push --force`, or similar without explicit human approval.

### Reading files

- Read CONTEXT.md before exploring a new repo — it tells you what each file does, so you don't need to open 20 files to find the right one.
- Read only the files you need. Don't read every file in the repo "for context."

### Context & Log Hygiene

- When running commands that produce massive output (e.g., test runs, builds, logs):
  - **Do not** dump the entire log into the conversation history.
  - Extract only the error trace / stack trace (typically the last 30-50 lines or specific failure blocks).
  - If you must read a long file, specify line ranges (`StartLine` and `EndLine`) instead of loading the whole file at once.

## 5. Pre-Delivery Checklist

Before reporting a task as complete, verify:

- [ ] Code compiles / runs without errors
- [ ] Lint passes (if enforcement tooling is configured)
- [ ] No debug artifacts left (console.log, print, debugger, commented-out code)
- [ ] Tests pass (existing + new)
- [ ] README.md / CONTEXT.md updated if architecture changed
- [ ] Commit message follows conventions (RULE.md §4b)
- [ ] Every changed line traces to the user's request (RULE.md §2)

---

**These guidelines are working if:** fewer unnecessary changes in diffs, fewer rewrites due to overcomplication, assumptions are stated instead of stalling the task, clarifying questions only come up for genuine forks — not every ambiguity, the right companion file gets loaded without the human having to name it explicitly, retry loops don't exceed 3 attempts on the same error, and the pre-delivery checklist catches issues before the human sees them.
