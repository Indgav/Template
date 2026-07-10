# SKILL.md

Author: MINH THUONG LE NGUYEN

Hands-on skills — refactoring, optimization, debugging, documentation.
Language-agnostic, works across all projects. This is not convention (see `RULE.md`) — this is how to do things.

---

## 1. Safe Refactoring

**Golden rule:** Every intermediate step must keep the code working. No "work in progress" commits.

### Process

```
1. Audit current state (what features are working)
2. Break into small steps, each verifiable
3. Execute one step, verify immediately
4. If something breaks → rollback last step, don't pile on
```

### Example: splitting one file into many

```
BAD:  Delete old code, rewrite everything with imports
      → if it breaks, you have no idea what went wrong

GOOD:
1. Create new file, copy target function
2. Export function from new file
3. Import in old file, use it instead of local version
4. Test → OK
5. Delete original code
6. Test again → OK
```

**Each step = 1 small diff, immediately verifiable.**

### Dependency ordering

Before refactoring, map the dependency chain:
```
A (no deps) → B (depends on A) → C (depends on B)
```

Refactor from **leaf to root** (C → B → A). Never go the other way.

---

## 2. Performance Optimization

**Rule #1:** Measure before optimizing. No measurement = guessing.

### Tools

| Platform | Tool | What to look at |
|----------|------|-----------------|
| Browser | DevTools → Performance | Frame rate, JS time, Paint, Layout |
| Browser | DevTools → Memory | Heap, GC frequency, leaks |
| Browser | DevTools → Rendering | FPS meter, Layer borders |
| Node.js | `--inspect` + Chrome DevTools | CPU profile, heap snapshot |
| Python | `cProfile` / `py-spy` | Function call time |
| Rust | `perf` / `flamegraph` | CPU hotspots |
| General | `time` / `hyperfine` | CLI execution time |

### Strategy

```
1. Measure → identify bottleneck (CPU? Memory? I/O? Render?)
2. Only optimize that specific spot
3. Measure again → compare
4. If no improvement → undo, try another approach
5. Repeat
```

### Universal techniques (any language)

| Technique | When to use | How |
|-----------|-------------|-----|
| **Pre-allocate / Pool** | Hot path creates/destroys objects repeatedly | Allocate array upfront, reuse instead of new/free |
| **Batch operations** | Many similar operations | Group into one pass (batch insert, batch render, batch network) |
| **Lazy init** | Object not needed immediately | Initialize on first use, not at startup |
| **Cache** | Repeated computation with same input | Store result, don't recompute |
| **Avoid copy** | Large data structures | Use references/pointers, shallow copy when possible |
| **Debounce / Throttle** | Events fire rapidly (scroll, resize, input) | Limit handler execution frequency |
| **Index** | Lookup in large lists | Use Map/HashMap instead of Array.find |

### Realtime / animation loop tips

- [ ] Single main loop (no multiple rAF/setInterval)
- [ ] No `new` in hot path (unless pooled)
- [ ] No DOM queries (`getElementById`, `querySelector`) inside loop
- [ ] Minimize layout recalc: batch DOM writes, avoid interleaved reads
- [ ] Pre-allocate buffers for dynamic data
- [ ] Use typed arrays / memory views instead of object arrays
- [ ] Cap pixel ratio (e.g. `Math.min(devicePixelRatio, 2)`)

---

## 3. Debugging

### When nothing appears / nothing works

Checklist:
```
1. Any console errors? (ReferenceError = missing function/import)
2. Read the last stack trace line first — that's where it failed.
3. Correct input/output types? (string vs number, null vs undefined)
4. Network request succeeded? (status 200? CORS?)
5. Correct config/path? (file exists? env var set?)
```

### General debugging techniques

| Technique | How |
|----------|-----|
| **Print log** | `console.log({key: value})` — log as object to see variable names |
| **Breakpoint** | `debugger;` or DevTools breakpoint — inspect call stack |
| **Binary search** | Comment out half the code → check if error remains → narrow down |
| **Diff** | Compare current code against last known working version |
| **Isolate** | Extract suspect code into a standalone file, test independently |

### Common error messages

| Error | Likely cause |
|-------|-------------|
| `Cannot read property 'x' of null/undefined` | Variable not initialized |
| `x is not a function` | Wrong import or incorrect type |
| `Unexpected token` | Syntax error (missing `}` or `)`) |
| `Module not found` | Wrong path, missing file, missing extension |
| `CORS` | Cross-origin request missing required headers |
| `Out of memory` | Memory leak, infinite loop |
| `Import declaration not found` | Wrong relative path or missing file extension |

For infrastructure, network, or deployment debugging (servers, PXE, device drivers, ops) — see §8 Infra & Network Debugging, not this section.

---

## 4. Writing Great Documentation

| Principle | How |
|-----------|-----|
| **Accurate** | Only write what you've verified (ran the code, read the source, checked the console). Never guess. |
| **Concise** | Cut 50% of the words. "In order to perform action X, you need to do Y" → "Do X, need Y". |
| **Clean** | Clear structure: headers, bullets, code blocks, tables. Proper spacing. |
| **Readable** | Short code blocks (≤15 lines). Tables for comparisons. Bullets for lists. |

### Standard document structure

```markdown
# TITLE — Short, descriptive

## Quick Start
[3-5 lines: install + run + verify]

## Usage
[code examples, each ≤15 lines]

## API / API Reference
[function list with @param, @returns]

## Notes
[edge cases, caveats, troubleshooting]
```

### Format selector guide

| Content | Format |
|---------|--------|
| Quick tutorial | `## Quick Start` + copy-paste code block |
| Concept explanation | Short paragraph + bullet list |
| Comparison | Table (left = criterion, right = description) |
| Code demo | Code block ≤15 lines, key lines commented |
| Warning | `> **Note:** ...` |
| Cross-reference | `See also: [link](#section)` |

### Prompt template for writing docs

Copy-paste:

```
Write documentation for [feature/file].

Requirements:
- Accurate: verify with [method]
- Concise: cut filler words
- Clean: use tables, bullets, code blocks appropriately
- Structure: [Quick Start / Usage / API / Notes]

Base on code at [file path].
```

### Documentation completeness checklist

- [ ] Every exported function has JSDoc / docstring
- [ ] README.md has a copy-paste Quick Start
- [ ] CONTEXT.md updated when architecture changes
- [ ] Code blocks in docs have been tested → output is correct
- [ ] No "probably", "maybe", "usually" — only verified facts
- [ ] No copy-paste from unverified sources

---

## 5. Writing End-User Manuals

### How AI understands the GUI without seeing it

AI can't see the interface — it must read UI code to infer the layout.

```
Prompt template:

Write an end-user manual for [app name].
- Read CONTEXT.md to understand what the app does
- Read [component/.html/.jsx files] to understand the UI
- Write for end users (can browse the web, can't code)
- Structure: Overview → Features → FAQ/Troubleshooting
```

### Standard user manual structure

```markdown
# [App Name] — User Guide

## Overview
[What is this app for? 2-3 sentences.]

## Getting Started
[How to access, login (if any), main screen layout.]

## Features

### [Feature 1: clear name]
[Summary: what does this feature do?]

**How to use:**
1. Step 1 — specific click/shortcut
2. Step 2 — what you'll see
3. Step 3 — additional options

> Tip: [if applicable]

### [Feature 2]
...

## FAQ / Troubleshooting

| Problem | Cause | Solution |
|---------|-------|----------|
```

### UI element descriptions

| UI element | Documentation phrasing |
|------------|----------------------|
| Button | `Click **"Button Name"** to [action]` |
| Form | `Enter [info] into the [field name] field, then click Submit` |
| Table | `The table shows [data]. Click a row to view details.` |
| Modal/Dialog | `A popup window appears. Fill in the details → Save.` |
| Dropdown/Menu | `Select [option] from the dropdown.` |
| Tabs | `Switch between Tab A and Tab B to view different data.` |
| Search | `Type a keyword into the search box; results appear below.` |

### User manual checklist

- [ ] Every "click here" matches the actual UI (verified against code)
- [ ] A new user can use the app immediately without asking questions
- [ ] No technical jargon (API, render, state...) unless explained
- [ ] FAQ covers 3-5 most common problems
- [ ] Each feature walkthrough ≤ 7 steps (split if longer)
- [ ] No code blocks (this is for users, not developers)

---

## 6. New Project Setup Workflow

**Goal:** Clean code, high performance, maintainable from the first commit.

### 6.0. Codebase Archaeology (Onboarding onto existing projects)

When tasked with modifying an existing codebase that you are seeing for the first time:
1. **Identify the Stack**: Check package manifests (`package.json`, `Cargo.toml`, etc.) to find dependencies and build commands.
2. **Find the Entry Point**: Trace from the manifest to the main file (e.g., `src/index.ts`, `main.go`, `app.py`).
3. **Locate Core Routes/Logic**: Scan the entry point for routing, server initialization, or main loop setups.
4. **Read CONTEXT.md & README.md**: Spend your first steps understanding constraints, not searching files.
5. **Do not change configuration or refactor** until you have successfully run the existing test suite or verified the baseline project runs.

### 6.1. Understand — before touching the keyboard

```
[] Read requirements, distill into a 5-line spec
[] Determine:
    - Platform (web, mobile, CLI, API?)
    - Language / framework
    - Dependencies (which libraries, which versions)
    - Entry point?
    - Output? (web page? REST API? CLI tool?)
[] Sketch architecture: components → data flow → file structure
```

**Output:** A `CONTEXT.md` file summarizing the project, or update the prompt.

### 6.2. Scaffold — file structure + config first

```
1. Create directory structure per RULE.md:
    src/core/  src/features/  src/lib/  src/config/
    assets/    tests/

2. Create files:
    README.md     ← Quick Start (draft)
    CONTEXT.md    ← Project summary (architecture, stack, entry)
    AGENTS.md     ← Copy from template
    RULE.md       ← Copy from template
    SKILL.md      ← Copy from template (optional)
    DESIGN.md     ← Required if there's a UI
    DESIGN-COMPONENTS.md ← Optional, only if the UI has many custom components

3. Initialize:
    package.json / Cargo.toml / pyproject.toml / go.mod
    Copy the matching config(s) from RULE.md §7 `enforcement/` for the detected stack
    pre-commit install (wires the copied configs into a real gate)
    Git repo + .gitignore + first commit: "init"
```

**Output:** Clean repo, ready to code.

### 6.3. MVP — core feature runs

```
1. Code the entry point first (main.js, main.py, main.rs)
2. Code core logic (no UI, no decoration)
3. Test: "Hello World" works
4. Add features one by one, verify each:
    - Add feature → run → OK?
    - OK → commit
    - Not OK → fix immediately, don't accumulate
5. Once core works → add UI / CLI interface
```

**Rule:** Every commit is a working feature. No "WIP" commits.

### 6.4. Polish — code quality + perf

After MVP runs:

```
1. Apply RULE.md:
    - Section 1: Simplicity First — delete dead code
    - Section 3: Code Quality — JSDoc, naming, section headers
    - Section 5: Project Structure — files still messy?

2. Apply SKILL.md:
    - Section 2: Optimize — measure bottleneck, optimize
    - Section 1: Refactor — split files >300 lines

3. Verify:
    - Lint passes
    - Type check passes
    - 60fps (if animation)
    - Memory: no leaks
```

### 6.5. Documentation — for users + AI

```
1. README.md complete:
    - Install (1 command)
    - Run (1 command)
    - Project structure

2. CONTEXT.md complete:
    - Stack, entry point
    - Architecture (which file does what)
    - Non-obvious rules

3. User manual (if GUI):
    - Overview → Features → FAQ
```

### 6.6. Deploy

See Deploy Checklist (section 7).

### Summary: 6 steps for every project

```
1. Understand → CONTEXT.md
2. Scaffold → File structure + config
3. MVP → Core feature works
4. Polish → RULE.md + SKILL.md
5. Docs → README + CONTEXT + user manual
6. Deploy → Checklist
```

> **Golden rule:** Never skip steps 1 and 2. Coding without understanding = rewriting later.

---

## 7. Deploy Checklist (cross-platform)

### General

- [ ] Build succeeds (0 errors, 0 warnings)
- [ ] Tests pass (unit + integration)
- [ ] File sizes within budget (<500KB gzipped for web)
- [ ] Console / logs clean, no debug output
- [ ] Responsive / mobile works
- [ ] Error handling: 404, 500, timeout show cleanly
- [ ] Environment variables: correct values for production

### Web

- [ ] CDN URLs: correct version, no 404
- [ ] `prefers-reduced-motion`: animations disabled when needed
- [ ] Meta tags: viewport, description, OG
- [ ] Fallback: core feature works without JS (if applicable)

### API / Backend

- [ ] Rate limiting
- [ ] Input validation (server-side)
- [ ] CORS: only allow expected origins
- [ ] Logging: no PII logged
- [ ] Graceful shutdown

### Mobile

- [ ] Touch events work
- [ ] Keyboard: enter submits, tab order correct
- [ ] Safe area (notch, status bar) respected

---

## 8. Infra & Network Debugging

Parallel to §3, for infrastructure/ops work (servers, network devices, deployment systems) rather than application code.

### Checklist

```
1. Read the system/service log first (journalctl, Event Viewer, vendor log) — don't guess before checking.
2. Reproduce with the lowest-noise tool: ping/traceroute before assuming DNS, curl -v before assuming an app bug.
3. Capture traffic when protocol behavior is in question (tcpdump/Wireshark) — read the handshake, don't just note "it doesn't work".
4. Isolate: test on one node/segment before rolling to the fleet.
5. Compare against last known-working config/state — diff, don't assume.
```

### Techniques

| Technique | Tool | Use for |
|-----------|------|---------|
| **Log tailing** | `journalctl -f`, `tail -f`, Event Viewer | Service crash, permission denial, timing of failure |
| **Packet capture** | `tcpdump`, Wireshark | DHCP/PXE handshake, TLS negotiation, unexpected drops |
| **Service state** | `systemctl status`, `Get-Service` | Is it running, when did it last restart |
| **Network reachability** | `ping`, `traceroute`/`tracert`, `nc -zv` | Rule out routing/firewall before blaming the app |
| **Config diff** | `diff`, `git diff` (if tracked) | What actually changed since last-known-working |
| **Driver/hardware** | `dmesg`, Device Manager, DISM | "No drives detected", missing storage controller, boot failures |

### Common infra error patterns

| Symptom | Likely cause |
|---------|--------------|
| PXE client boots then reboots immediately | Missing driver in boot image, or wrong boot file architecture |
| "No drives detected" during install | Storage controller driver missing from boot image (slipstream via DISM) |
| DHCP/proxyDHCP offers ignored | Case-sensitive filename mismatch, or two DHCP servers racing |
| Works locally, fails over network | Firewall, CORS, or port binding (`0.0.0.0` vs `127.0.0.1`) |
| Works on one machine, not another | Environment/config drift — diff the two configs first |

---

## 9. Safe Infra Change

Parallel to §1 (Safe Refactoring), for changes to running systems where "just try it" risks an outage.

**Golden rule:** never make a production-affecting change without a rollback path already known before you start.

### Process

```
1. Record current working state (config file, service status, working boot log) before touching anything.
2. Make the change on one isolated node/segment/VM first, never the whole fleet.
3. Verify the specific thing that was broken is now fixed — not just "no errors".
4. Roll out gradually; watch for regressions at each step.
5. If something breaks → restore the recorded state immediately. Don't debug live in production.
```

### Pre-change checklist

- [ ] Rollback plan written down before starting, not improvised after breaking
- [ ] Current config/state backed up or noted
- [ ] Change tested on a non-critical device/segment first
- [ ] Maintenance window / low-traffic time if the service is in active use
- [ ] Someone else (or future-you) can undo this without remembering this session

---

## 10. Testing Strategy

### Test types — pick the right level

| Level | What it tests | Speed | When to write |
|-------|-------------|-------|---------------|
| **Unit** | One function, isolated | Fast | Every new function with logic |
| **Integration** | Multiple modules together | Medium | API endpoints, DB queries |
| **E2E** | Full user flow | Slow | Critical paths only |

Default to unit tests. Escalate to integration only when the interaction between modules IS the thing being tested.

### Naming convention

```
test_<what>_<condition>_<expected>

Examples:
  test_calculateTotal_emptyCart_returnsZero
  test_login_invalidPassword_returns401
  test_upload_fileTooLarge_showsError
```

### Structure (Arrange-Act-Assert)

```
1. Arrange — set up data, mocks, fixtures
2. Act    — call the function / make the request
3. Assert — check ONE behavior per test
```

### What NOT to test

- Don't test framework/library internals.
- Don't test private methods directly — test through public API.
- Don't assert exact error message strings (fragile).
- Don't test trivial getters/setters.

### What to ALWAYS test

- [ ] Happy path (normal input → expected output)
- [ ] Edge cases (empty, null, boundary values)
- [ ] Error cases (invalid input → correct error)
- [ ] Any bug fix (test that reproduces the bug FIRST)

---

## 11. Project-Specific Examples

### Three.js animation (Three.js project)

**Optimization:**
```javascript
// BAD: 400 individual meshes → 400 draw calls
for () { scene.add(new THREE.Mesh(geo, mat)) }

// GOOD: 1 InstancedMesh → 1 draw call
new THREE.InstancedMesh(geo, mat, 400)

// BAD: set position per object → 400 matrix updates
mesh.position.set(x, y, z)

// GOOD: BufferAttribute → 1 needsUpdate
positions[i*3] = x; positions[i*3+1] = y; positions[i*3+2] = z
geo.attributes.position.needsUpdate = true
```

**Debug:**
- `CONTEXT_LOST_WITH_WARNING` → GPU memory exhausted
- `Program took too long to compile` → shader too complex
- Nothing visible: check camera position + lighting + frustum

### Web Audio

- Auto-play requires user gesture → click handler fallback
- iOS: `audioContext.resume()` only works inside click handler
- Check `audioEl.error` if MP3 fails to load
- Fallback: Web Audio API synthesis when MP3 is unavailable

### When using SKILL.md in other projects

- Replace `## 11. Project-Specific Examples` with content relevant to that project
- Or delete this section if not needed
