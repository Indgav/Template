# PROMPT.md

Author: MINH THUONG LE NGUYEN

Boostable prompt templates for AI agents. Copy-paste + fill in `[...]`.

---

## 🎯 Simple Task (1-2 sentences)

```
[noun] [verb] [detail]. Read CONTEXT.md + RULE.md first.
```

**Example:**
> Add a reset button to the form. Read CONTEXT.md + RULE.md first.

---

## 📋 Task with Verification

```
[Task]
- Files: [file paths]
- Follow RULE.md: [section numbers, e.g. 1, 3, 5]
- Verify: [check 1], [check 2]
```

**Example:**
> Fix email input validation.
> - Files: src/utils/validation.ts
> - Follow RULE.md: 2, 3
> - Verify: invalid emails show error message, valid emails pass, no console errors

---

## 🧱 Multi-Step Task

```
1. [step 1] → verify: [check]
2. [step 2] → verify: [check]
3. [step 3] → verify: [check]
```

**Example:**
> 1. Calculate checkout total with 10% tax → verify: correct total printed
> 2. Add `<span id="tax-amount">` below subtotal → verify: visible, styled
> 3. Style per DESIGN.md tokens → verify: match colors and font-sizes

---

## 🐛 Bug Fix

```
Bug: [description]
Repro: [steps to reproduce]
Expected: [correct behavior]
Files: [related files]
```

**Example:**
> Bug: Dropdown menu closes immediately on mobile touch.
> Repro: Tap dropdown on mobile screen -> it flashes and closes
> Expected: Menu remains open until outside click
> Files: src/components/Dropdown.tsx
> Read CONTEXT.md to understand component event propagation.

---

## ✨ New Feature

```
Feature: [name]
Spec: [brief description]
Files: [files to create/modify]
Follow RULE.md: [section]
Verify: [check]
```

**Example:**
> Feature: Dark mode toggle switch
> Spec: Toggle button in navbar, persists theme to localStorage, flips HTML attributes
> Files: src/components/ThemeToggle.tsx, src/styles/theme.css
> Follow RULE.md: 3
> Verify: changes theme instantly, saves state on reload, meets WCAG contrast rules

---

## 🔍 Quick Question (no code)

```
[what/why/how]: [context]
```

**Example:**
> `how`: how does the auth middleware validate sessions?
> `why`: why does the DB query use a subselect instead of a join?
> `what`: which file handles the checkout payment processing?

---

## 📦 Full Template (for large tasks)

```
## Goal
[1-2 sentence description of outcome]

## Plan
1. [step 1] → verify: [check]
2. [step 2] → verify: [check]
3. [step 3] → verify: [check]

## Files
[file paths, comma separated]

## Rules
RULE.md sections: [section numbers, e.g. 1,3,5]
CONTEXT.md: [yes/no]
DESIGN.md: [yes/no]
DESIGN-COMPONENTS.md: [yes/no]

## Notes
[edge cases, special notes]
```

**Example:**
> ## Goal
> Implement JWT authentication middleware for REST API.
>
> ## Plan
> 1. Create JWT verification helper → verify: decrypts and validates token correctly
> 2. Add middleware wrapper to routes → verify: returns 401 on missing/expired tokens
> 3. Write unit tests for mock tokens → verify: passes clean and handles errors
>
> ## Files
> src/middleware/auth.go, src/utils/jwt.go
>
> ## Rules
> RULE.md sections: 2b, 3
> CONTEXT.md: yes
> DESIGN.md: no
>
> ## Notes
> - Read secret key from environment variables only
> - Token must contain user ID and expiration claims (max 2 hours)

---

## Tips

| Situation | Do | Don't |
|-----------|-----|-------|
| New task | Clear spec + verification | "Make it look nice" |
| Bug fix | Include repro steps | "It's broken, fix it" |
| Multi-step | Numbered steps + verify each | One long paragraph |
| Need code context | "Read CONTEXT.md + [file]" | No guidance |
| Small edit | 1 sentence + mention RULE.md | Over-explain |
