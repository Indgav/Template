# DESIGN.md

Author: MINH THUONG LE NGUYEN

Design system — universal for web, mobile, CLI, game, and any visual medium.
This is not a rulebook. It is a toolkit: use intentionally, break intentionally.

---


> Component-by-component specs (buttons, inputs, modals, tables...), data visualization, iconography, layout patterns, microcopy, and theming live in `DESIGN-COMPONENTS.md` — load that file only when the task names a specific component or pattern.

---

## 1. Design Philosophy

Design with purpose. Every visual choice — color, spacing, motion, shadow —
must answer the question: *"What does this communicate to the user?"*

### Principles

- **Beauty is function.** A well-crafted UI builds trust, guides attention,
  and makes interaction feel effortless. Never sacrifice polish for speed.
- **Intention over habit.** Don't add a shadow because "cards have shadows."
  Add it because the card needs separation from the surface behind it.
- **Context over consistency.** A landing page hero can have bold gradients
  and heavy typography. A data table should be quiet and efficient. Same system,
  different dials.
- **Break rules when the result is better.** This file exists to guide, not
  to cage. If you understand why a rule exists, you know when to break it.

### Project Type Matrix

Different projects need different design dials:

| Aspect | Web App | Landing Page | Mobile App | CLI/TUI | Game UI | Dashboard |
|--------|---------|-------------|------------|---------|---------|-----------|
| Color | restrained | expressive | restrained | minimal | thematic | restrained |
| Motion | functional | theatrical | functional | none | immersive | minimal |
| Shadow | subtle | dramatic | flat | none | 2D/3D mix | subtle |
| Texture | none | rich | none | ascii only | heavy | none |
| Typography | compact | display | compact | monospace | game font | compact |

---

## 2. Core Principles

1. Every screen has one clear primary goal.
2. Each functional area has one visually dominant primary action.
3. Important content must be visible and easy to find.
4. Every visual choice must be intentional — no arbitrary colors, spacing, or sizes.
5. Reuse existing components before creating new ones.
6. Error, success, warning, loading, and disabled states must be distinct.
7. The interface must support keyboard navigation and screen readers.
8. Text contrast must meet WCAG AA at minimum, AAA where possible.
9. Loading, empty, and error states must exist on every data-driven screen.
10. No rule is absolute — break any rule when the result is genuinely better.

---

## 3. Color System

### 3.1. Base Palette (50–950 Scale)

Each hue has 10 steps. 50 is lightest, 950 is darkest.

```
50  = lightest (surface tint, backgrounds)
100 = very light (hover states, light containers)
200 = light (subtle borders, disabled backgrounds)
300 = medium light (disabled text, muted elements)
400 = medium (secondary borders)
500 = base hue (primary brand color)
600 = medium dark (hover on brand)
700 = dark (active on brand, strong text)
800 = very dark (headers, emphasis)
900 = darkest (near-black, forced contrast)
950 = absolute darkest (edge case contrast)
```

### 3.2. Gray / Neutral

```css
--gray-50:  #f8fafc;
--gray-100: #f1f5f9;
--gray-200: #e2e8f0;
--gray-300: #cbd5e1;
--gray-400: #94a3b8;
--gray-500: #64748b;
--gray-600: #475569;
--gray-700: #334155;
--gray-800: #1e293b;
--gray-900: #0f172a;
--gray-950: #020617;
```

### 3.3. Brand Primary

```css
--primary-50:  #eff6ff;
--primary-100: #dbeafe;
--primary-200: #bfdbfe;
--primary-300: #93c5fd;
--primary-400: #60a5fa;
--primary-500: #3b82f6;
--primary-600: #2563eb;
--primary-700: #1d4ed8;
--primary-800: #1e40af;
--primary-900: #1e3a8a;
--primary-950: #172554;
```

### 3.4. Semantic Colors

```css
--success-50:   #f0fdf4;
--success-500:  #22c55e;
--success-900:  #14532d;

--warning-50:   #fffbeb;
--warning-500:  #f59e0b;
--warning-900:  #78350f;

--danger-50:    #fef2f2;
--danger-500:   #ef4444;
--danger-900:   #7f1d1d;

--info-50:      #f0f9ff;
--info-500:     #0ea5e9;
--info-900:     #0c4a6e;
```

### 3.5. Data Visualization Palette

12 categorical colors for charts, graphs, and diagrams:

```css
--chart-01: #3b82f6;  /* blue */
--chart-02: #ef4444;  /* red */
--chart-03: #22c55e;  /* green */
--chart-04: #f59e0b;  /* amber */
--chart-05: #8b5cf6;  /* violet */
--chart-06: #06b6d4;  /* cyan */
--chart-07: #ec4899;  /* pink */
--chart-08: #84cc16;  /* lime */
--chart-09: #f97316;  /* orange */
--chart-10: #14b8a6;  /* teal */
--chart-11: #a855f7;  /* purple */
--chart-12: #e11d48;  /* rose */
```

For sequential data (heatmap, density): use single hue 50→900.
For diverging data (positive/negative): blend two complementary hues.

### 3.6. Light Mode Tokens

```css
--surface:         #ffffff;
--surface-raised:  #ffffff;
--surface-overlay: #ffffff;
--surface-popover: #ffffff;
--surface-sidebar: #f8fafc;

--bg-page:         #f8fafc;
--bg-subtle:       #f1f5f9;
--bg-muted:        #e2e8f0;

--text-primary:    #0f172a;
--text-secondary:  #475569;
--text-muted:      #94a3b8;
--text-disabled:   #cbd5e1;
--text-inverse:    #ffffff;

--border:          #e2e8f0;
--border-strong:   #cbd5e1;
--border-focus:    #3b82f6;

--shadow-color:    rgb(15 23 42 / 0.08);
```

### 3.7. Dark Mode Tokens

```css
--surface:         #0f172a;
--surface-raised:  #1e293b;
--surface-overlay: #1e293b;
--surface-popover: #1e293b;
--surface-sidebar: #020617;

--bg-page:         #020617;
--bg-subtle:       #0f172a;
--bg-muted:        #1e293b;

--text-primary:    #f8fafc;
--text-secondary:  #cbd5e1;
--text-muted:      #64748b;
--text-disabled:   #475569;
--text-inverse:    #0f172a;

--border:          #334155;
--border-strong:   #475569;
--border-focus:    #60a5fa;

--shadow-color:    rgb(0 0 0 / 0.4);
```

### 3.8. Alpha / Overlay Tokens

```css
--alpha-overlay:   rgb(0 0 0 / 0.5);    /* modal scrim */
--alpha-light:     rgb(255 255 255 / 0.1); /* subtle highlight */
--alpha-hover:     rgb(0 0 0 / 0.05);   /* hover overlay (light) */
--alpha-hover-inv: rgb(255 255 255 / 0.1); /* hover overlay (dark) */
--alpha-active:    rgb(0 0 0 / 0.1);    /* press overlay */
```

### Usage Guide

| Brand element | Token range | Example |
|--------------|-------------|---------|
| Backgrounds | 50–100 | card, sidebar |
| Interactive hover | 100–200 | button hover |
| Borders | 200–300 | input border |
| Disabled text | 300–400 | label disabled |
| Body text | 600–700 | paragraph |
| Headings | 800–900 | title |
| Brand accent | 500 | primary button |
| Brand hover | 600 | button hover |
| Brand active | 700 | button press |

---

## 4. Typography

### 4.1. Font Stacks

```css
--font-sans:    'Inter', ui-sans-serif, system-ui, -apple-system,
                BlinkMacSystemFont, 'Segoe UI', sans-serif;

--font-mono:    'JetBrains Mono', 'SFMono-Regular', Consolas,
                'Liberation Mono', Menlo, monospace;

--font-display: 'Inter', ui-sans-serif, system-ui, sans-serif;
```

### 4.2. Fluid Type Scale

Uses `clamp()` for responsive sizing without breakpoints:

```css
--text-xs:    clamp(0.75rem, 0.7rem + 0.25vw, 0.875rem);    /* 12–14px */
--text-sm:    clamp(0.875rem, 0.8rem + 0.375vw, 1rem);      /* 14–16px */
--text-base:  clamp(1rem, 0.925rem + 0.375vw, 1.125rem);     /* 16–18px */
--text-lg:    clamp(1.125rem, 1rem + 0.625vw, 1.375rem);     /* 18–22px */
--text-xl:    clamp(1.25rem, 1.1rem + 0.75vw, 1.625rem);     /* 20–26px */
--text-2xl:   clamp(1.5rem, 1.25rem + 1.25vw, 2rem);         /* 24–32px */
--text-3xl:   clamp(1.875rem, 1.5rem + 1.875vw, 2.5rem);     /* 30–40px */
--text-4xl:   clamp(2.25rem, 1.75rem + 2.5vw, 3rem);         /* 36–48px */
--text-5xl:   clamp(3rem, 2.25rem + 3.75vw, 4rem);           /* 48–64px */
--text-6xl:   clamp(3.75rem, 2.75rem + 5vw, 5rem);           /* 60–80px */
```

### 4.3. Font Weight Scale

```css
--font-thin:        100;
--font-extralight:  200;
--font-light:       300;
--font-normal:      400;
--font-medium:      500;
--font-semibold:    600;
--font-bold:        700;
--font-extrabold:   800;
--font-black:       900;
```

### 4.4. Line Height Scale

```css
--leading-none:    1;
--leading-tight:   1.15;
--leading-snug:    1.3;
--leading-normal:  1.5;
--leading-relaxed: 1.625;
--leading-loose:   2;
```

### 4.5. Letter Spacing

```css
--tracking-tighter: -0.03em;
--tracking-tight:   -0.015em;
--tracking-normal:  0;
--tracking-wide:    0.025em;
--tracking-wider:   0.05em;
--tracking-widest:  0.1em;
```

### 4.6. Pairing Guide

| Context | Font | Weight | Leading | Tracking |
|---------|------|--------|---------|----------|
| Display headline | sans | 700–900 | tight | tighter |
| H1 | sans | 700 | tight | tight |
| H2 | sans | 700 | snug | tight |
| H3 | sans | 600 | snug | normal |
| H4 | sans | 600 | normal | normal |
| Body large | sans | 400 | relaxed | normal |
| Body | sans | 400 | relaxed | normal |
| Body small | sans | 400 | normal | normal |
| Label | sans | 500 | normal | wide |
| Caption | sans | 500 | normal | wider |
| Code | mono | 400 | normal | normal |
| Numeric (tables) | mono | 400–600 | normal | normal |

### 4.7. Max Line Length

- Long-form reading: 65–75 characters
- UI body text: 60–80 characters
- Labels and captions: 30–50 characters
- Hero headlines: 15–25 characters per line

---

## 5. Spacing & Sizing

### 5.1. Spacing Scale (4px base)

```css
--space-0:   0px;
--space-px:  1px;
--space-0.5: 2px;
--space-1:   4px;
--space-1.5: 6px;
--space-2:   8px;
--space-2.5: 10px;
--space-3:   12px;
--space-3.5: 14px;
--space-4:   16px;
--space-5:   20px;
--space-6:   24px;
--space-7:   28px;
--space-8:   32px;
--space-9:   36px;
--space-10:  40px;
--space-11:  44px;
--space-12:  48px;
--space-14:  56px;
--space-16:  64px;
--space-20:  80px;
--space-24:  96px;
--space-28:  112px;
--space-32:  128px;
--space-36:  144px;
--space-40:  160px;
--space-44:  176px;
--space-48:  192px;
--space-52:  208px;
--space-56:  224px;
--space-60:  240px;
--space-64:  256px;
--space-72:  288px;
--space-80:  320px;
--space-96:  384px;
```

### 5.2. Default Spacing Rules

| Context | Space token |
|---------|-------------|
| Icon to adjacent text | `--space-2` (8px) |
| Label to input | `--space-2` (8px) |
| Form fields (vertical) | `--space-5` (20px) |
| Button horizontal padding | `--space-4` (16px) |
| Button vertical padding | `--space-2` (8px) — `--space-3` (12px) |
| Card padding (mobile) | `--space-4` (16px) |
| Card padding (desktop) | `--space-6` (24px) |
| Page padding (mobile) | `--space-4` (16px) |
| Page padding (tablet) | `--space-6` (24px) |
| Page padding (desktop) | `--space-8` (32px) |
| Section separator | `--space-12` (48px) — `--space-20` (80px) |
| Content group margin | `--space-8` (32px) |

### 5.3. Touch Target Sizing

Minimum interactive target size: **40×40px** (WCAG 2.2).
Recommended for thumb reach (mobile): **48×48px**.

```
Icon only:    40×40px (with padding)
Icon button:  40×40px
Text button:  40px height × auto width
Input:        40px height (default), 48px (mobile)
Switch:       40×24px
Radio/Check:  20×20px (visual) + 40×40px (hit area)
```

---

## 6. Elevation & Layering

### 6.1. Z-Index Layer Map

```css
--z-base:        0;
--z-content:     10;     /* page content */
--z-sticky:      20;     /* sticky headers */
--z-nav:         30;     /* navigation bars */
--z-dropdown:    40;     /* dropdown menus, popovers */
--z-sidebar:     50;     /* side panels, drawers */
--z-overlay:     60;     /* modal scrim/backdrop */
--z-modal:       70;     /* modal dialogs */
--z-toast:       80;     /* toasts, notifications */
--z-tooltip:     90;     /* tooltips, popups */
```

### 6.2. Shadow Scale

```css
/* LIGHT MODE - Multi-layered shadows for realistic depth */
--shadow-xs:    0 1px 2px 0 rgba(0, 0, 0, 0.05);
--shadow-sm:    0 1px 3px 0 rgba(0, 0, 0, 0.08), 0 1px 2px -1px rgba(0, 0, 0, 0.04);
--shadow-md:    0 4px 6px -1px rgba(0, 0, 0, 0.08), 0 2px 4px -2px rgba(0, 0, 0, 0.04);
--shadow-lg:    0 10px 15px -3px rgba(0, 0, 0, 0.08), 0 4px 6px -4px rgba(0, 0, 0, 0.03);
--shadow-xl:    0 20px 25px -5px rgba(0, 0, 0, 0.08), 0 10px 10px -5px rgba(0, 0, 0, 0.03);
--shadow-2xl:   0 25px 50px -12px rgba(0, 0, 0, 0.15);
--shadow-inner: inset 0 2px 4px 0 rgba(0, 0, 0, 0.05);

/* DARK MODE - Modern Vercel/Linear dark ambient glows */
--shadow-xs-dark:    0 1px 2px 0 rgba(0, 0, 0, 0.5), inset 0 1px 0 0 rgba(255, 255, 255, 0.03);
--shadow-sm-dark:    0 1px 3px 0 rgba(0, 0, 0, 0.5), 0 1px 2px -1px rgba(0, 0, 0, 0.3), inset 0 1px 0 0 rgba(255, 255, 255, 0.05);
--shadow-md-dark:    0 4px 6px -1px rgba(0, 0, 0, 0.5), 0 2px 4px -2px rgba(0, 0, 0, 0.3), inset 0 1px 0 0 rgba(255, 255, 255, 0.06);
--shadow-lg-dark:    0 10px 15px -3px rgba(0, 0, 0, 0.6), 0 4px 6px -4px rgba(0, 0, 0, 0.4), inset 0 1px 0 0 rgba(255, 255, 255, 0.08);
--shadow-xl-dark:    0 20px 25px -5px rgba(0, 0, 0, 0.7), 0 10px 10px -5px rgba(0, 0, 0, 0.5), inset 0 1px 0 0 rgba(255, 255, 255, 0.1);
--shadow-2xl-dark:   0 25px 50px -12px rgba(0, 0, 0, 0.8), inset 0 1px 0 0 rgba(255, 255, 255, 0.12);
--shadow-inner-dark: inset 0 2px 4px 0 rgba(0, 0, 0, 0.8);

/* Glow borders and Double Borders */
--border-premium: 1px solid var(--border);
--border-premium-inner: inset 0 1px 0 0 rgba(255, 255, 255, 0.05);
```

### 6.3. Elevation Usage Map

| Elevation | Component | Shadow | Z-index |
|-----------|-----------|--------|---------|
| 0 (base) | Page content | none | `z-base` |
| 1 (raised) | Card, list item | `shadow-xs` | `z-base` |
| 2 (sticky) | Sticky header | `shadow-sm` | `z-sticky` |
| 3 (nav) | Navbar, sidebar | `shadow-sm` to `shadow-md` | `z-nav` |
| 4 (dropdown) | Dropdown, popover | `shadow-lg` | `z-dropdown` |
| 5 (overlay) | Scrim backdrop | none (blur + alpha) | `z-overlay` |
| 6 (modal) | Modal, drawer | `shadow-xl` to `shadow-2xl` | `z-modal` |
| 7 (toast) | Toast, notification | `shadow-lg` | `z-toast` |
| 8 (tooltip) | Tooltip | `shadow-md` | `z-tooltip` |

### 6.4. Backdrop Blur

```css
--blur-sm:    blur(4px);
--blur-md:    blur(8px);
--blur-lg:    blur(16px);
--blur-xl:    blur(24px);
```

### Apple-style Glassmorphism Recipe

```css
.glass-surface {
  background: rgba(var(--surface-rgb), 0.7) !important;
  backdrop-filter: var(--blur-lg) saturate(190%) !important;
  -webkit-backdrop-filter: var(--blur-lg) saturate(190%) !important;
  border: 1px solid rgba(255, 255, 255, 0.08);
  box-shadow: 0 8px 32px 0 rgba(0, 0, 0, 0.08);
}
```

Use blur for:
- Modal scrim (instead of solid color) → `blur-sm` + `--alpha-overlay`
- Frosted glass surfaces → `blur-lg` + surface with alpha
- Navigation backgrounds → `blur-md` for translucency

---

## 7. Border Radius

```css
--radius-none:    0px;
--radius-xs:      2px;
--radius-sm:      4px;
--radius-md:      6px;
--radius-lg:      8px;
--radius-xl:      12px;
--radius-2xl:     16px;
--radius-3xl:     24px;
--radius-full:    9999px;
```

### Component Radius Map

| Component | Radius | Note |
|-----------|--------|------|
| Button (sm) | `--radius-md` | small buttons |
| Button (md/lg) | `--radius-lg` | default buttons |
| Input, Select | `--radius-lg` | form controls |
| Card | `--radius-xl` | standard card |
| Modal | `--radius-2xl` | dialog container |
| Dropdown | `--radius-lg` | menu surface |
| Tooltip | `--radius-md` | tooltip surface |
| Badge | `--radius-full` | pill/capsule |
| Chip | `--radius-full` | removable tag |
| Avatar | `--radius-full` | circular profile |
| Skeleton | `--radius-md` | loading placeholder |
| Notification | `--radius-lg` | toast container |

---

## 8. Motion System

### 8.1. Duration Scale

```css
--duration-instant:  50ms;    /* micro-feedback, press, toggle */
--duration-fast:     120ms;   /* hover, focus ring, small state change */
--duration-normal:   180ms;   /* standard transitions */
--duration-slow:     250ms;   /* moderate transitions, panel open */
--duration-slower:   350ms;   /* large transitions, modal enter */
--duration-slowest:  500ms;   /* page transitions, emphasis */
```

### 8.2. Easing Curves

```css
--ease-linear:       linear;
--ease-in:           cubic-bezier(0.4, 0, 1, 1);
--ease-out:          cubic-bezier(0, 0, 0.2, 1);
--ease-in-out:       cubic-bezier(0.4, 0, 0.2, 1);

--ease-emphasized:   cubic-bezier(0.2, 0, 0, 1);
--ease-emphasized-in:  cubic-bezier(0.3, 0, 0.8, 0.15);
--ease-emphasized-out: cubic-bezier(0.15, 0, 0, 1);

--ease-spring:       cubic-bezier(0.34, 1.56, 0.64, 1);
--ease-bounce:       cubic-bezier(0.68, -0.55, 0.27, 1.55);
```

### 8.3. Easing Selector Guide

| Motion type | Easing | Duration | Example |
|-------------|--------|----------|---------|
| Enter (modal, panel) | `ease-emphasized-out` | `slow` | element appears |
| Exit (modal close) | `ease-emphasized-in` | `fast` | element disappears |
| State change (toggle) | `ease-out` | `fast` | switch, checkbox |
| Hover | `ease-out` | `instant` | link, button hover |
| Focus ring | `ease-out` | `instant` | keyboard focus |
| Page transition | `ease-emphasized` | `slower` | route change |
| Spring (drag, bounce) | `ease-spring` | `slow` | pull-to-refresh |
| Micro-feedback (press) | `ease-in` | `instant` | button press scale |

### 8.4. Choreography (Sequence Staging)

Don't animate everything at once. Stage multi-part animations:

```
1. Scrim fade in           → duration: fast,   delay: 0ms
2. Modal slide up + fade   → duration: slow,   delay: 80ms
3. Modal content stagger   → duration: normal, delay: 80ms + 40ms each
4. Focus trap element      → duration: instant, delay: after step 3
```

**Stagger delay increment:** `40ms` for subtle, `80ms` for dramatic, `120ms` for playful.

### 8.5. What to Animate

| Property | Performance | Use for |
|----------|-------------|---------|
| `opacity` | ✅ cheap | fades, reveals, dismissals |
| `transform` | ✅ cheap | position, scale, rotate — GPU composited |
| `filter` | ⚠️ moderate | blur, brightness transitions |
| `color` | ⚠️ moderate | text color transitions |
| `background` | ❌ expensive | avoid; use opacity + transform instead |
| `width/height` | ❌ expensive | avoid; use scale transform |
| `box-shadow` | ⚠️ moderate | only when shadow change is essential |
| `top/left/margin` | ❌ expensive | always prefer transform |

### 8.6. Reduced Motion

Respect `prefers-reduced-motion` for every animation:

```css
@media (prefers-reduced-motion: reduce) {
  *, *::before, *::after {
    animation-duration: 0.01ms !important;
    transition-duration: 0.01ms !important;
    scroll-behavior: auto !important;
  }
}
```

For critical animations that communicate state (loading, progress), replace
with non-animated alternatives:
- Loader spinner → static "Loading..." text
- Progress bar → numeric percentage
- Skeleton → static placeholder box

### 8.7. Gesture Physics (Mobile / Touch)

```css
--spring-tension:  300;
--spring-friction: 25;
--swipe-threshold: 80px;
--snap-duration:   250ms;
```

---

## 9. Interaction Patterns

### 9.1. Click / Tap

| State | Visual | Timing |
|-------|--------|--------|
| Default | component resting state | — |
| Hover (desktop) | subtle lift / color shift / glow | `instant` |
| Active / Press | scale(0.97) + color intensify | `instant` |
| Focus | visible ring (2px, primary, offset 2px) | `instant` |
| Disabled | opacity 0.4, no shadow, no pointer | — |

**Press ripple effect (mobile):**
```css
--ripple-duration: 400ms;
--ripple-color: rgb(255 255 255 / 0.3);
--ripple-max-scale: 2.5;
```

### 9.2. Hover (Desktop Only)

Three hover styles, choose one per component family:

1. **Lift** — `transform: translateY(-1px)` + shadow increase
   → Cards, panels, clickable rows
2. **Glow** — box-shadow with primary color at low opacity
   → Primary CTAs, featured items
3. **Underline** — border-bottom or text-decoration
   → Links, inline navigation

### 9.3. Focus Ring

```css
/* Default */
--focus-ring: 0 0 0 2px var(--primary-500), 0 0 0 4px var(--primary-100);

/* High contrast (forced colors mode) */
--focus-ring-hc: 0 0 0 3px CanvasText;
```

Every interactive element must have a visible focus ring.
Never use `outline: none` without a replacement.

### 9.4. Drag & Drop

```css
--drag-opacity: 0.8;
--drag-scale: 1.05;
--drag-shadow: var(--shadow-lg);
--drop-highlight: var(--primary-100);
--drop-border: 2px dashed var(--primary-300);
```

**Behavior:**
- Drag source: opacity → 0.4, original position holder
- Drag ghost: follow cursor at `--drag-opacity`, `--drag-scale`, `--drag-shadow`
- Drop target: `--drop-highlight` background + `--drop-border`
- Cancel: animate ghost back to source position (`ease-emphasized`, 250ms)

### 9.5. Swipe

| Direction | Common action | Threshold |
|-----------|--------------|-----------|
| Left | Delete, archive, dismiss | 80px |
| Right | Complete, mark read, reveal actions | 80px |
| Top → bottom | Pull to refresh, close (modal) | 60px |
| Bottom → top | Dismiss (bottom sheet), show more | 60px |

### 9.6. Keyboard Navigation

| Key | Action |
|-----|--------|
| `Tab` | Move focus forward |
| `Shift + Tab` | Move focus backward |
| `Enter` / `Space` | Activate focused element |
| `Escape` | Close modal, popover, dropdown |
| `Arrow keys` | Navigate within list, tabs, menu |
| `Home` / `End` | Jump to first/last item in list |
| `Delete` | Remove selected item (with confirmation) |
| `Ctrl + Z` | Undo |
| `Ctrl + Shift + Z` | Redo |
| `?` | Show keyboard shortcuts (desktop apps) |

**Focus order must follow visual layout** (top→bottom, left→right).
Use `tabindex="0"` for interactive elements, `tabindex="-1"` for focusable
via script only.

---

## 10. Accessibility

### 10.1. WCAG Compliance

| Level | Required? | Target |
|-------|-----------|--------|
| A | ✅ always | All content |
| AA | ✅ always | All content |
| AAA | ⚠️ when possible | Text contrast, large text (18px+), focus visible |

### 10.2. Color & Contrast

- Text ≤ 18px: contrast ratio ≥ 4.5:1 (AA)
- Text ≥ 18px bold / ≥ 24px: contrast ratio ≥ 3:1 (AA)
- UI components and graphical objects: contrast ratio ≥ 3:1
- Non-text contrast: focus indicators, icons, chart elements

### 10.3. Keyboard

- Every interactive element reachable via Tab
- Focus order matches visual layout
- Visible focus ring on all interactive elements
- No keyboard traps (Escape to close, Tab to move through)
- `aria-*` attributes for custom components

### 10.4. Screen Reader

- Semantic HTML (`<nav>`, `<main>`, `<aside>`, `<button>`)
- Heading hierarchy: h1 → h2 → h3 (don't skip levels)
- Alt text on all meaningful images
- `aria-label` on icon-only buttons
- `aria-live="polite"` for dynamic content updates

### 10.5. Color Blindness

Simulate and verify for these three most common types:
- **Deuteranopia** (green-blind, ~6% males)
- **Protanopia** (red-blind, ~2% males)
- **Tritanopia** (blue-blind, <1%)

**Rules:**
- Never use color alone to convey meaning (add icon, text, pattern)
- Chart colors must work in grayscale
- Error states: icon (⚠️) + color + text
- Success states: icon (✅) + color + text

---

## 11. Design Quality Checklist

Before considering a design or implementation complete:

### Visual
- [ ] One clear primary action per screen
- [ ] Typography has clear hierarchy (size + weight + spacing)
- [ ] Spacing is consistent with the 4px scale
- [ ] All colors come from the defined token system
- [ ] No arbitrary values — every px, color, and shadow is intentional
- [ ] Existing components reused where possible
- [ ] No unintended overflow or scroll

### Responsive
- [ ] Works on mobile (320px), tablet (768px), desktop (1280px+)
- [ ] Touch targets ≥ 40×40px
- [ ] No horizontal scroll on any breakpoint
- [ ] Forms use single column on mobile

### Interaction
- [ ] Every interactive element has hover, focus, active, and disabled states
- [ ] Loading, empty, and error states exist for every data-driven view
- [ ] Animations are purposeful, performant, and respect `prefers-reduced-motion`
- [ ] Keyboard navigation works (Tab, Enter, Escape, arrow keys)
- [ ] Focus ring is visible on all interactive elements

### Accessibility
- [ ] Color contrast meets WCAG AA minimum
- [ ] Screen reader: semantic HTML, heading hierarchy, alt text, aria labels
- [ ] Color is never the only differentiator (add icons, patterns, text)
- [ ] Focus order matches visual layout

### Performance
- [ ] Animations use only `opacity` and `transform` (GPU composited)
- [ ] No layout thrashing (batch DOM writes, avoid interleaved reads)
- [ ] Animation duration ≤ 500ms for all transitions
- [ ] Skeleton loading instead of spinner for content-heavy pages

### Theming
- [ ] Works in light mode and dark mode (no hardcoded black/white)
- [ ] No grayscale colors outside the gray palette
- [ ] Brand colors are tokenized, not scattered as hex values
