---
name: web-tailwind-design-token-system
description: >-
  Use when: Setting up Tailwind CSS v3 or v4 for a new web application or multi-brand design system. Establishes a scalable Tailwind CSS design token architecture using CSS custom properties, semantic color roles, CVA component variants, and conflict-free class merging. Produces: Centralized CSS token stylesheet with light/dark semantic variables. | Kích hoạt khi cần: Hệ thống Design Tokens Tailwind CSS và Kiến trúc Utility Responsive - Thiết lập kiến trúc design token Tailwind CSS mở rộng linh hoạt bằng CSS custom properties, semantic color roles, biến thể component CVA và gộp class không xung đột..
---

# Tailwind CSS Design Tokens and Responsive Utility Architecture (Hệ thống Design Tokens Tailwind CSS và Kiến trúc Utility Responsive)

> **Language Rule / Quy tắc ngôn ngữ:** Respond in the user's language (English or Vietnamese) or bilingually when requested.
> **Category / Danh mục:** Frontend & Web Engineering | **Repository:** `vbc-official/web-tailwind-design-token-system`
> **VI Summary:** Thiết lập kiến trúc design token Tailwind CSS mở rộng linh hoạt bằng CSS custom properties, semantic color roles, biến thể component CVA và gộp class không xung đột.

## 1. When to Use / Khi nào kích hoạt
- Setting up Tailwind CSS v3 or v4 for a new web application or multi-brand design system.
- Replacing hardcoded hex colors, magic spacing numbers, and inconsistent typography across components with semantic tokens.
- Implementing dark mode, high-contrast themes, or multi-tenant brand theming without duplicating component styles.
- Standardizing variant APIs for buttons, badges, inputs, and cards using Class Variance Authority (CVA) and `tailwind-merge`.

## 2. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn
- Two-tier token hierarchy: map primitive palette/scale values to semantic CSS variables (`--bg-surface`, `--text-primary`, `--border-subtle`).
- Never construct dynamic Tailwind class names via string concatenation (`bg-${color}-500`); use complete static class strings or CSS variables.
- Use `cn()` (`clsx` + `tailwind-merge`) on every reusable UI component so consumer `className` overrides resolve predictably.
- Design mobile-first with fluid spacing/typography scales and consistent breakpoint conventions.

## 3. Required Inputs / Dữ liệu đầu vào
| Input Field | Requirement & Format |
| :--- | :--- |
| **Tailwind Version & Setup** | Tailwind v3 (`tailwind.config.*`) or v4 (`@theme` in CSS), plus PostCSS or Vite plugin configuration. |
| **Brand & Theme Specification** | Color palettes, typography scale, border radii, elevation shadows, and light/dark/brand theme requirements. |
| **Component Inventory** | List of core UI primitives and their required visual variants, sizes, and interactive states. |
| **Browser Support Targets** | Minimum browser versions for CSS features such as `oklch()`, `color-mix()`, and CSS nesting. |

## 4. Step-by-Step Workflow / Quy trình thực hiện
### Step 1: Define Primitive and Semantic CSS Tokens
  - Declare primitive scale variables and semantic role variables under `:root` and `[data-theme='dark']` (or `.dark`) in global CSS.
  - Ensure semantic token names describe intent (e.g., `--color-danger-bg`, `--color-text-muted`) rather than visual hue.

### Step 2: Wire Tokens into Tailwind Theme Configuration
  - Map CSS custom properties into `theme.extend` (v3) or `@theme` (v4) so utilities like `bg-surface` and `text-muted` work natively.
  - Configure custom font families, z-index layers, and animation keyframes in the central theme rather than ad-hoc arbitrary values.

### Step 3: Build Variant-Driven Component Primitives
  - Create a `cn` utility combining `clsx` and `tailwind-merge` (configured with any custom font-size or color groups).
  - Define component variants (`intent`, `size`, `state`) using CVA and expose typed `VariantProps`.

### Step 4: Enforce Contrast, Focus, and Responsive Standards
  - Apply consistent `focus-visible:outline` / `focus-visible:ring` tokens across all interactive elements.
  - Audit responsive layouts at 375px, 768px, 1024px, and 1440px to verify spacing rhythm and zero horizontal overflow.

### Step 5: Validate Purging and Linting
  - Configure `prettier-plugin-tailwindcss` or ESLint Tailwind rules to enforce class ordering and catch invalid utilities.
  - Inspect the compiled production CSS bundle size to verify unused utilities are purged cleanly.

## 5. Rules, Formulas & Guardrails / Quy tắc kiểm soát
- WCAG Contrast Guardrail: normal text semantic pairs must achieve >= 4.5:1 contrast ratio; large text (>= 18pt or 14pt bold) and UI borders >= 3:1.
- Arbitrary Value Cap: avoid `[...]` arbitrary values for colors, spacing, or font sizes unless it is a one-off layout constraint documented with a comment.
- No Dynamic Interpolation: Tailwind's static scanner requires full class names; map dynamic states via lookup objects (`STATUS_CLASSES[status]`).

## 6. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu
### Common Pitfalls to Avoid
- [!] Using `@apply` heavily across dozens of CSS files, recreating fragile BEM stylesheets and bloating output CSS.
- [!] Forgetting to configure `tailwind-merge` when adding custom `text-*` font-size classes, causing `text-brand` and `text-sm` to conflict.
- [!] Hardcoding `dark:` overrides on every component instead of flipping semantic CSS variables at the theme root.

### Verification Checklist
- [ ] Centralized CSS token stylesheet with light/dark semantic variables.
- [ ] Updated Tailwind v3 config or v4 `@theme` block.
- [ ] Typed `cn()` helper and CVA-powered UI primitive components.
- [ ] Verified contrast compliance and clean production CSS build.
