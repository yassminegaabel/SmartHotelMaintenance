---
name: "Smart Hotel Maintenance — Admin GMAO"
description: "A modern Angular-admin-inspired (Mantis / Berry / Datta Able) design system with royal-blue/indigo accents, crisp white cards, subtle shadows, and pastel KPI badges."
---

## Overview

**Smart Hotel Maintenance** is a B2B hospitality CMMS (GMAO hôtelière) styled after modern Angular admin dashboards (Mantis, Berry, Datta Able). Crisp white cards with soft rounded corners and subtle ambient shadows sit on a cool light-gray canvas (`#F5F7FB`), anchored by vibrant royal-blue (`#2563EB`) and indigo (`#4F46E5`) accents and pastel KPI badges.

## Colors

The palette pairs a vibrant **Royal Blue** (`#2563EB` primary, `#1D4ED8` primary-container) and **Indigo** (`#4F46E5` secondary, `#EEF2FF` pastel secondary-container) with a clean cool-slate canvas (`#F5F7FB`) and pure white cards (`#FFFFFF`).

Pastel KPI & semantic status tokens:
- **Pastel Amber (`warning-container` / `on-warning-container`)**: High priority (*Haute*) and overdue SLA alerts.
- **Pastel Green (`success-container` / `on-success-container`)**: Closed / resolved (*Clôturée* / *Résolue*).
- **Pastel Gray (`neutral-badge` / `on-neutral-badge`)**: Pending spare parts (*En attente de pièces*).
- **Pastel Blue (`info-container` / `on-info-container`)**: In-progress interventions (*En cours*).

```yaml
colors:
  warning: "#D97706"
  on-warning: "#2A2A2A"
  warning-container: "#FEF3C7"
  on-warning-container: "#92400E"
  success: "#059669"
  on-success: "#1C1C1C"
  success-container: "#ECFDF5"
  on-success-container: "#065F46"
  neutral-badge: "#F1F5F9"
  on-neutral-badge: "#475569"
  info: "#2563EB"
  on-info: "#FFFFFF"
  info-container: "#EFF6FF"
  on-info-container: "#1D4ED8"
  light:
    primary: "#2563EB"
    on-primary: "#FFFFFF"
    primary-container: "#1D4ED8"
    on-primary-container: "#FFFFFF"
    secondary: "#4F46E5"
    on-secondary: "#FFFFFF"
    secondary-container: "#EEF2FF"
    on-secondary-container: "#3730A3"
    tertiary: "#7C3AED"
    on-tertiary: "#FFFFFF"
    tertiary-container: "#F5F3FF"
    on-tertiary-container: "#5B21B6"
    error: "#DC2626"
    on-error: "#FFFFFF"
    error-container: "#FEF2F2"
    on-error-container: "#991B1B"
    background: "#F5F7FB"
    on-background: "#0F172A"
    surface: "#F5F7FB"
    surface-dim: "#E2E8F0"
    surface-bright: "#FFFFFF"
    surface-container-lowest: "#FFFFFF"
    surface-container-low: "#F8FAFC"
    surface-container: "#F1F5F9"
    surface-container-high: "#E2E8F0"
    surface-container-highest: "#CBD5E1"
    on-surface: "#0F172A"
    surface-variant: "#E2E8F0"
    on-surface-variant: "#475569"
    outline: "#64748B"
    outline-variant: "#E2E8F0"
    inverse-surface: "#1E293B"
    inverse-on-surface: "#F8FAFC"
    inverse-primary: "#93C5FD"
  dark:
    primary: "#60A5FA"
    on-primary: "#1B347D"
    primary-container: "#2563EB"
    on-primary-container: "#FFFFFF"
    secondary: "#818CF8"
    on-secondary: "#1E1B4B"
    secondary-container: "#312E81"
    on-secondary-container: "#E0E7FF"
    tertiary: "#A78BFA"
    on-tertiary: "#2E1065"
    tertiary-container: "#4C1D95"
    on-tertiary-container: "#EDE9FE"
    error: "#F87171"
    on-error: "#641717"
    error-container: "#991B1B"
    on-error-container: "#FEE2E2"
    background: "#0F172A"
    on-background: "#F1F5F9"
    surface: "#0F172A"
    surface-dim: "#0F172A"
    surface-bright: "#1E293B"
    surface-container-lowest: "#1E293B"
    surface-container-low: "#1E293B"
    surface-container: "#334155"
    surface-container-high: "#475569"
    surface-container-highest: "#64748B"
    on-surface: "#F1F5F9"
    surface-variant: "#334155"
    on-surface-variant: "#CBD5E1"
    outline: "#94A3B8"
    outline-variant: "#334155"
    inverse-surface: "#F1F5F9"
    inverse-on-surface: "#0F172A"
    inverse-primary: "#2563EB"
```

## Typography

**Plus Jakarta Sans** gives KPI figures and section headings a crisp, modern Angular-admin geometric character, **Inter** delivers clean legibility for French operational tables and sidebar navigation, and **Source Code Pro** formats incident references (`INC-2026-0412`). All numeric metrics and table figures use `tabular-nums`.

```yaml
typography:
  display-lg:
    fontFamily: "Plus Jakarta Sans"
    fontSize: 36px
    fontWeight: 700
    lineHeight: 42px
    letterSpacing: -0.5px
  display-lg-mobile:
    fontFamily: "Plus Jakarta Sans"
    fontSize: 28px
    fontWeight: 700
    lineHeight: 34px
    letterSpacing: -0.25px
  headline-lg:
    fontFamily: "Plus Jakarta Sans"
    fontSize: 24px
    fontWeight: 700
    lineHeight: 30px
    letterSpacing: -0.25px
  headline-md:
    fontFamily: "Plus Jakarta Sans"
    fontSize: 18px
    fontWeight: 600
    lineHeight: 24px
    letterSpacing: 0px
  title-md:
    fontFamily: "Inter"
    fontSize: 16px
    fontWeight: 600
    lineHeight: 22px
    letterSpacing: 0px
  title-sm:
    fontFamily: "Inter"
    fontSize: 14px
    fontWeight: 600
    lineHeight: 20px
    letterSpacing: 0px
  body-md:
    fontFamily: "Inter"
    fontSize: 14px
    fontWeight: 400
    lineHeight: 20px
    letterSpacing: 0px
  body-sm:
    fontFamily: "Inter"
    fontSize: 12px
    fontWeight: 400
    lineHeight: 16px
    letterSpacing: 0.1px
  label-lg:
    fontFamily: "Inter"
    fontSize: 14px
    fontWeight: 500
    lineHeight: 20px
    letterSpacing: 0px
  label-md:
    fontFamily: "Inter"
    fontSize: 12px
    fontWeight: 500
    lineHeight: 16px
    letterSpacing: 0.2px
  label-sm:
    fontFamily: "Inter"
    fontSize: 12px
    fontWeight: 500
    lineHeight: 14px
    letterSpacing: 0.3px
  mono-sm:
    fontFamily: "Source Code Pro"
    fontSize: 12px
    fontWeight: 500
    lineHeight: 16px
    letterSpacing: 0px
```

## Layout & Spacing

Designed for a **1440px desktop** operations viewport with a persistent 256px left navigation sidebar and a fluid main workspace. A strict **4px / 8px** spacing scale keeps KPI cards, chart cards, filter bars, and table rows aligned.

```yaml
spacing:
  gutter-xs: 4px
  gutter-sm: 8px
  gutter-md: 16px
  gutter-lg: 24px
  gutter-xl: 32px
  section: 24px
  page-margin: 32px
```

## Elevation & Depth

Cards sit on `surface-container-lowest` (`#FFFFFF`) over the cool `surface` (`#F5F7FB`) canvas, using soft rounded corners (`rounded-xl` / `16px` for cards, `rounded-lg` / `12px` for inner panels), a subtle `1px` `outline-variant` (`#E2E8F0`) hairline border, and a soft ambient `shadow-sm` lift.

## Shapes

Soft, approachable Angular-admin radii: `rounded-md` (8px) for buttons, inputs, and sidebar nav items; `rounded-lg` (12px) for inner containers and icon badges; `rounded-xl` (16px) for KPI, chart, and table cards; `rounded-full` for pastel status badges.

```yaml
rounded:
  sm: 4px
  DEFAULT: 6px
  md: 8px
  lg: 12px
  xl: 16px
  full: 9999px
```

## Motion & Micro-interaction

Interactions are crisp and immediate. Hovering table rows, sidebar links, and filter chips transitions background and border colors within `100ms` (`ease-out`). Nothing loops or pulses decoratively.

```yaml
motion:
  state-change:
    duration: 100ms
    delay: 0ms
    timingFunction: ease-out
  surface-enter:
    duration: 200ms
    delay: 0ms
    timingFunction: cubic-bezier(0.2, 0, 0, 1)
```

## Voice & Content Strategy

- **Language & Tone**: French (*fr*), professional, concise, and action-oriented. Avoids marketing buzzwords.
- **Capitalisation**: Sentence case for headings, table headers, and buttons (`Nouvelle panne`, `Exporter le rapport`).
- **Terminology**: Use *Panne* (incident), *Intervention* (work order), *Technicien* (assigned technician), *En attente de pièces* (pending parts), *Clôturée* (closed).
- **Formatting**: Dates in `DD/MM/YYYY` or relative French (`Il y a 18 min`), incident IDs in monospace (`INC-2026-0412`).

## Components

Component implementations live as individual HTML sticker sheet files in
`components/`. Each file contains the canonical, styled HTML components with
`<!-- COMPONENT: name -->` comment markers. Read each file before use.

- **Badge** → `@components/badge.html` — `badge-numeric`, `badge-dot`
- **Button** → `@components/button.html` — `button-primary`, `button-icon`, `button-with-icon`
- **Card** → `@components/card.html` — `card-elevated`, `card-action`, `card-interactive`, `card-interactive-2`
- **Searchbar** → `@components/searchbar.html` — `searchbar-standard`, `searchbar-with-suggestions`
- **Table** → `@components/table.html` — `table-standard`, `table-interactive`, `table-selectable`
