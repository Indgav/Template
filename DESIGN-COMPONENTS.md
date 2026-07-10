# DESIGN-COMPONENTS.md

Author: MINH THUONG LE NGUYEN

Component-by-component specs, data visualization, iconography, layout patterns, microcopy, and theming. Split out of `DESIGN.md` to keep the core token/principles file lightweight — load this file only when the task names a specific component, chart, icon, layout pattern, or brand/theming concern. Foundational tokens (color, type, spacing, motion, elevation) are in `DESIGN.md`.

---

## 1. Component Specifications

Each component spec includes: **anatomy → size variants → states → icon support → edge cases → accessibility**.

### 1.1. Button

**Anatomy:**
```
[ Icon? ] [ Label ] [ Badge? ]
```

**Size variants:**

| Prop | sm | md | lg |
|------|:---:|:---:|:---:|
| Height | 32px | 40px | 48px |
| Padding X | 12px | 16px | 20px |
| Font size | 14px | 14px | 16px |
| Radius | 6px | 8px | 8px |
| Gap (icon-text) | 6px | 8px | 10px |

**Style variants:** `primary` / `secondary` / `ghost` / `danger` / `link`

**States:**
- Default → hover → active → focus → disabled → loading
- Loading: preserve width, replace text or icon with spinner
- Disabled: opacity 0.4, `cursor: not-allowed`, no shadow

**Icon support:**
- Leading icon: default for CTAs
- Trailing icon: for external links, expand indicators
- Icon only: must have `aria-label`, tooltip on hover

**Edge cases:**
- Very long text: truncate with ellipsis, max-width
- Two buttons side-by-side: 12px gap, equal height
- Full-width on mobile: `width: 100%` for primary actions

**Accessibility:**
```html
<button role="button" aria-disabled="true|false">
```

### 1.2. Input

**Anatomy:**
```
[ Label ] [ Leading Icon? ] [ Input ] [ Trailing Icon? ] [ Helper / Error ]
```

**Variants:** `text` / `password` / `email` / `number` / `search` / `tel` / `url`

**States:** default → hover → focus → filled → error → disabled → read-only

**Validation:**
- Error: red border + error message below input
- Success: green border (optional, only after user action)
- Warning: amber border (optional, for soft validation)

**Edge cases:**
- Placeholder is not a label — always use visible `<label>`
- Autofill: browser default styles may override; use `@-webkit-autofill` reset
- Long input: no wrap, horizontal scroll inside input

### 1.3. Select

Same anatomy as Input + chevron icon on right.

**Variants:** `single` / `multiple` / `searchable`

**States:** same as Input + `open` (dropdown visible) + `option-hovered` + `option-selected`

### 1.4. Checkbox & Radio

```
Checkbox: [box] Label
Radio:    [circle] Label
```

| State | Checkbox | Radio |
|-------|----------|-------|
| Unchecked | empty box | empty circle |
| Checked | checkmark + primary fill | filled dot + primary ring |
| Indeterminate | dash icon (checkbox only) | — |
| Disabled | opacity 0.4 | opacity 0.4 |
| Focus | ring | ring |

- Minimum hit area: 40×40px (wrap in invisible extension)
- Label clickable: `<label>` wraps both input and text
- Group: vertical stack with 12px gap

### 1.5. Switch / Toggle

```
OFF: [○─────────]
ON:  [─────────●]
```

| Prop | Value |
|------|-------|
| Width | 44px (default), 52px (large) |
| Height | 24px (default), 28px (large) |
| Knob size | 20px, 24px |
| Transition | `ease-out`, `fast` |
| ON color | primary-500 |
| OFF color | gray-300 |

**States:** off → on → disabled (with label)

### 1.6. Card

**Anatomy:**
```
┌─────────────────────────┐
│  [Media / Image]        │
│  Title                  │
│  Description            │
│  [Optional actions]     │
└─────────────────────────┘
```

**Variants:**
- `default`: border + subtle shadow
- `elevated`: shadow only, no border
- `outlined`: border only, no shadow
- `flat`: no border, no shadow (for nested card groups)

**Padding:** 16px (mobile), 24px (desktop)

**States (interactive card):**
- Default → hover (lift + shadow increase) → focus (ring)

### 1.7. Modal / Dialog

**Anatomy:**
```
[ Scrim (overlay) ]
  ┌─────────────────────┐
  │  Title    [Close ×] │
  │  Content            │
  │  [Actions]          │
  └─────────────────────┘
```

| Part | Spec |
|------|------|
| Width | 480px (default), 640px (large), 320px (small) |
| Max height | 80vh |
| Radius | 16px |
| Scrim | `--alpha-overlay` + `--blur-sm` |
| Enter animation | slide up (20px) + fade, `slow` |
| Exit animation | fade only, `fast` |
| Close | × button + Escape key + click scrim |

**Do not use for:** long forms, content needing its own URL,
complex multi-step workflows.

### 1.8. Dropdown Menu

```
┌───────────────┐
│  Item 1       │
│  Item 2       │ ◄ hover/focus
│  ───────────  │
│  Item 3 (sub) │ ►
│  Item 4       │
└───────────────┘
```

| Prop | Value |
|------|-------|
| Min width | 160px |
| Max width | 360px |
| Max height | 40vh (scroll) |
| Item height | 36px |
| Item padding X | 12px |
| Divider | 1px solid `--border` |
| Radius | 8px |
| Shadow | `shadow-lg` |

**States:** default → hover (primary-50 bg) → active (primary-100 bg) →
disabled (text-muted) → focus (ring)

### 1.9. Tabs

```
[ Tab 1 ] [ Tab 2 ] [ Tab 3 ] [ Tab 4 ]
─────────────────────────────────────────
                 Content
```

| Variant | Style |
|---------|-------|
| `underline` | text + bottom border on active |
| `pills` | filled bg on active (pill shape) |
| `segmented` | button group style |

**States:** inactive → hover → active → disabled

**Behavior:**
- Active tab: primary color, bold (600)
- Inactive: muted text
- Overflow: horizontal scroll on mobile, fade edges

### 1.10. Table

```
┌─────┬──────────┬──────┬────────┐
│  #  │ Name     │ Role │ Action │
├─────┼──────────┼──────┼────────┤
│  1  │ Alice    │ Admin│ [Edit] │
│  2  │ Bob      │ User │ [Edit] │
└─────┴──────────┴──────┴────────┘
```

| Prop | Value |
|------|-------|
| Cell padding | 12px 16px |
| Header height | 44px |
| Row height | 48px (default), 40px (compact) |
| Row hover | gray-50 bg |
| Header bg | gray-50, text semibold |
| Border | horizontal lines only (cleaner) |
| Radius | 8px wrapper |

**Mobile:**
- Convert to card list, or
- Horizontal scroll with sticky first column

**States:** loading, empty, error (inherit from §5 Writing & Microcopy).

### 1.11. Tooltip

```
     ┌─────────┐
     │  Text   │
     └─────────┘
         ▼
      [Element]
```

| Prop | Value |
|------|-------|
| Padding | 6px 10px |
| Font size | 12px |
| Radius | 4px |
| Background | gray-900 (light mode) / gray-100 (dark) |
| Text color | white (light) / gray-900 (dark) |
| Arrow | 4px CSS triangle, centered |
| Trigger | hover + focus (desktop), long press (mobile) |
| Delay show | 300ms |
| Delay hide | 100ms |
| Max width | 240px |

### 1.12. Toast / Notification

```
┌─────────────────────────────────┐
│  [icon] Title        [× Close]  │
│         Message                 │
└─────────────────────────────────┘
```

| Prop | Value |
|------|-------|
| Min width | 320px |
| Max width | 480px |
| Radius | 12px |
| Shadow | `shadow-lg` |
| Position | top-right (desktop), top-center (mobile) |
| Enter | slide in from right + fade, `slow` |
| Exit | fade + slide right, `fast` |
| Auto-dismiss | 4000ms (success), 6000ms (error) |
| Stack gap | 8px |

**Types:** `success` / `error` / `warning` / `info`

### 1.13. Skeleton / Placeholder

```css
--skeleton-base: #e2e8f0;
--skeleton-shine: #f1f5f9;
--skeleton-duration: 1.5s;
```

**Pattern:** shimmer animation (linear gradient sweep left-to-right).
Use for: text lines, avatars, cards, tables.

**Variants:**
- `text`: 3 lines at different widths (60%, 80%, 40%)
- `avatar`: circle 40×40px
- `card`: full card outline with placeholder image + 3 text lines
- `table`: header row + 4 data rows

### 1.14. Progress Bar

```
[████████░░░░░░░░░░░░] 40%
```

| Prop | Value |
|------|-------|
| Height | 6px (default), 4px (thin), 8px (thick) |
| Radius | full |
| Track color | gray-200 |
| Fill color | primary-500 (default), success-500 (complete) |
| Animation | `ease-out`, `slow` |

**Variants:** `determinate` (known %) / `indeterminate` (unknown, animated)
**Indeterminate style:** striped gradient + slide animation.

### 1.15. Badge

```
[Draft] [Active] [Archived]
```

| Size | Height | Padding X | Font |
|------|--------|-----------|------|
| sm | 18px | 6px | 11px |
| md | 22px | 8px | 12px |
| lg | 26px | 10px | 13px |

**Colors:** `default` / `primary` / `success` / `warning` / `danger` / `info`
**Variants:** `filled` / `outlined` / `subtle`
**Shape:** `pill` (default) / `square` (code/version badges)

### 1.16. Command Palette

**Anatomy:**
```
┌──────────────────────────────────────┐
│  🔍 Search settings, commands...      │
├──────────────────────────────────────┤
│  Common Commands                     │
│  > Open Dashboard              ⌘D    │
│  > Search Projects             ⌘P    │
│  > Toggle Dark Mode            ⌘⇧D   │
└──────────────────────────────────────┘
```

- **Keyboard Trigger:** `⌘+K` or `Ctrl+K`
- **Backdrop Blur:** Full screen overlay with `--blur-md`
- **Sizing:** Width 640px, max-height 480px, centered top (15% from top margin)
- **Active state:** Primary background accent, text-white on selected command

### 1.17. Status Indicator Dot

```
🟢 [Active] (pulsing glow ring)
```

- **CSS Implementation:**
```css
.status-dot {
  width: 8px;
  height: 8px;
  border-radius: 50%;
  position: relative;
  background-color: var(--status-color);
}
.status-dot::after {
  content: "";
  position: absolute;
  top: -4px; left: -4px; right: -4px; bottom: -4px;
  border-radius: 50%;
  border: 2px solid var(--status-color);
  animation: pulse-ring 2s cubic-bezier(0.215, 0.610, 0.355, 1) infinite;
  opacity: 0;
}
@keyframes pulse-ring {
  0% { transform: scale(0.5); opacity: 0; }
  50% { opacity: 0.5; }
  100% { transform: scale(1.5); opacity: 0; }
}
```

---

## 2. Data Visualization

### 2.1. Chart Types

| Data goal | Chart type |
|-----------|------------|
| Compare categories | Bar (horizontal if long labels) |
| Show trend over time | Line |
| Show part-to-whole | Donut (not pie — better label space) |
| Show distribution | Histogram |
| Show relationship | Scatter plot |
| Show composition over time | Stacked area |
| Show rank | Horizontal bar |

### 2.2. Chart Color Palette

**Categorical (12 max):** defined in `DESIGN.md` §3.5.

**Sequential (single hue):** use any hue ramp 100→700.
**Diverging (two hues):** blend two ramps through neutral midpoint.

### 2.3. Annotation Rules

- Labels: direct label on chart (not legend) when space allows
- Tooltip: appears on hover, shows exact value + unit
- Grid lines: only horizontal, muted (gray-200), dashed
- Axis: label rotated 0° (never 45° or 90°)
- Baseline: always zero for bar charts
- Responsive: ≥ 640px → full chart, < 640px → summary statistic

### 2.4. Accessibility in Charts

- All charts must have a text alternative (data table below)
- Pattern fills (stripes, dots) for color-blind viewers
- Direct labels instead of color-only legends
- Keyboard-navigable data points (tab + arrow keys)

---

## 3. Iconography

### 3.1. Icon Size Grid

```
12px  — inline with text, badges
16px  — default UI icon, button leading icon
20px  — navigation icon, sidebar item
24px  — section header icon, empty state
32px  — feature illustration, social icon
48px  — hero icon, large empty state
```

### 3.2. Component-Icon Map

| Component | Icon size | Placement |
|-----------|-----------|-----------|
| Button (sm) | 14px | leading |
| Button (md) | 16px | leading or trailing |
| Button (lg) | 20px | leading |
| Input | 16px | leading (search) or trailing (clear) |
| Menu item | 16px | leading |
| Navigation | 20px | leading |
| Badge | 12px | before text |
| Toast | 20px | leading |
| Empty state | 48px | center |
| Section header | 24px | before title |
| Alert | 20px | leading |

### 3.3. Style Rules

- Stroke weight: 1.5px (default), 2px (24px+)
- Corner radius: 1px (round), 0px (sharp) — pick one, stay consistent
- Filled variant: only for active states, toggles, emoji-style icons
- Use one library: Lucide, Heroicons, or Material Symbols — never mix

### 3.4. Accessibility

```html
<!-- Meaningful icon -->
<button aria-label="Close">
  <svg aria-hidden="true" focusable="false">...</svg>
</button>

<!-- Decorative icon -->
<span aria-hidden="true">
  <svg>...</svg>
</span>
```

- `aria-hidden="true"` on decorative icons
- `aria-label` on icon-only buttons
- `focusable="false"` on SVG to prevent IE focus

---

## 4. Layout Patterns

### 4.1. Breakpoints

```css
--bp-sm:  640px;   /* mobile landscape */
--bp-md:  768px;   /* tablet */
--bp-lg:  1024px;  /* laptop */
--bp-xl:  1280px;  /* desktop */
--bp-2xl: 1536px;  /* wide */
```

Mobile-first: write base styles for mobile, add `@media (min-width: ...)` for larger.

### 4.2. Page Container

```css
--container-sm:  640px;
--container-md:  768px;
--container-lg:  1024px;
--container-xl:  1280px;

.page-container {
  width: 100%;
  max-width: var(--container-xl);
  margin-inline: auto;
  padding-inline: 16px; /* → 32px at desktop */
}
```

### 4.3. Layout Primitives

Composable CSS layout primitives — use instead of custom flexbox per component:

```css
/* Stack: vertical flow with consistent gap */
.stack { display: flex; flex-direction: column; }
.stack--sm { gap: 8px; }
.stack--md { gap: 16px; }
.stack--lg { gap: 24px; }

/* Inline: horizontal flow with consistent gap */
.inline { display: flex; flex-wrap: wrap; }
.inline--sm { gap: 8px; }
.inline--md { gap: 16px; }

/* Cluster: auto-wrapping inline with gap */
.cluster { display: flex; flex-wrap: wrap; gap: 16px; }

/* Sidebar: fixed sidebar + flexible main */
.sidebar-layout {
  display: grid;
  grid-template-columns: 260px 1fr;
  gap: 24px;
}
@media (max-width: 768px) {
  .sidebar-layout { grid-template-columns: 1fr; }
}

/* Center: horizontal centering with max-width */
.center { max-width: var(--container-lg); margin-inline: auto; }

/* Switcher: switch from horizontal to vertical at breakpoint */
.switcher { display: flex; flex-wrap: wrap; }
.switcher > * { flex: 1 1 320px; } /* wrap when < 320px */

/* Bento Grid: modern asymmetrical grid layout */
.bento-grid {
  display: grid;
  grid-template-columns: repeat(12, 1fr);
  gap: var(--space-6);
}
.bento-card--small  { grid-column: span 4; }  /* 1/3 width */
.bento-card--medium { grid-column: span 6; }  /* 1/2 width */
.bento-card--large  { grid-column: span 8; }  /* 2/3 width */
.bento-card--full   { grid-column: span 12; } /* Full width */

@media (max-width: 768px) {
  .bento-card--small, .bento-card--medium, .bento-card--large, .bento-card--full {
    grid-column: span 12; /* Stack on mobile */
  }
}
```

### 4.4. Form Layout

- Single column by default
- Two columns only when: fields are related AND fit without wrapping
- Max width: 720px for primary forms
- Action row: align right (desktop), full-width primary (mobile)

### 4.5. Grid

- Mobile: 1 column
- Tablet: 2 columns
- Desktop: 3–4 columns
- Use CSS Grid (`grid-template-columns: repeat(auto-fill, minmax(300px, 1fr))`)
  for card grids

### 4.6. Safe Areas (Mobile / Foldable)

```css
/* Notch / status bar */
safe-area-inset-top;
safe-area-inset-bottom;

/* CSS env() for fixed elements */
padding-top: env(safe-area-inset-top);
padding-bottom: env(safe-area-inset-bottom);

/* Foldable: hinge area */
@media (spanning: single-fold-vertical) {
  /* avoid placing interactive elements in the hinge */
}
```

---

## 5. Writing & Microcopy

### 5.1. Voice & Tone

| Context | Voice | Example |
|---------|-------|---------|
| Error message | Direct, helpful, no blame | "The file couldn't be saved. Check permissions and try again." |
| Success message | Warm, brief | "Project created." |
| Empty state | Encouraging, action-oriented | "No invoices yet. Create your first invoice." |
| Onboarding | Friendly, guiding | "Let's set up your workspace in 2 minutes." |
| Technical | Precise, jargon where expected | "API key copied to clipboard." |
| Marketing | Bold, benefit-focused | "Build faster. Ship sooner." |

### 5.2. Terminology Glossary

| Use | Don't use |
|-----|-----------|
| "start" / "begin" | "initiate", "commence" |
| "stop" / "cancel" | "abort", "terminate" |
| "finish" / "complete" | "finalize" |
| "show" / "hide" | "display", "conceal" |
| "change" / "update" | "modify" |
| "remove" / "delete" | "eliminate", "eradicate" |
| "get started" | "onboard" (as verb for people) |
| "log in" | "authenticate" (for users) |
| "we" / "you" | avoid passive voice |

### 5.3. Error Message Framework

Every error message must answer three questions:

1. **What happened?** — "Your session expired."
2. **Why?** — "You were inactive for over 30 minutes."
3. **What can you do?** — "Log in again to continue."

Template:
```
Couldn't [action]. [Reason]. [Next step].
```

Good: *"Couldn't save file. The disk is full. Free up space and try again."*
Bad: *"Error saving file."*

### 5.4. Empty State Content

| Context | Title | Description | Action |
|---------|-------|-------------|--------|
| No items | "No [items] yet" | "[Items] will appear here once you create one." | "Create [item]" |
| No results | "No results found" | "Try adjusting your search or filters." | "Clear filters" |
| Not started | "Ready to begin?" | "Set up your first project in minutes." | "Get started" |

---

## 6. Theming & Branding

### 6.1. Skin Architecture

```
:root                    → global tokens (spacing, radius, shadows)
[data-theme="light"]     → light mode colors
[data-theme="dark"]      → dark mode colors
[data-brand="default"]   → brand hues
[data-brand="client-a"]  → alternate brand
```

### 6.2. Brand Color Ramp Generation

Given a brand hex color, generate the 50–950 ramp:

```
50  = lighten(hex, 90%)
100 = lighten(hex, 80%)
200 = lighten(hex, 60%)
300 = lighten(hex, 40%)
400 = lighten(hex, 20%)
500 = hex (base brand)
600 = darken(hex, 10%)
700 = darken(hex, 20%)
800 = darken(hex, 40%)
900 = darken(hex, 60%)
950 = darken(hex, 80%)
```

### 6.3. Logo Usage

- Navigation: 24–32px height
- Full logo: variable width, max 240px
- Favicon: 32×32px, brand mark only
- Dark mode: inverted or white version
- Clear space: minimum 16px around logo on all sides

---

