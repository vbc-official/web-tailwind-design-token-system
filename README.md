# Tailwind CSS Design Tokens and Responsive Utility Architecture (Hệ thống Design Tokens Tailwind CSS và Kiến trúc Utility Responsive)

> **Category / Danh mục:** Frontend & Web Engineering | **Repository:** `vbc-official/web-tailwind-design-token-system` | **License:** MIT

- **EN:** Establishes a scalable Tailwind CSS design token architecture using CSS custom properties, semantic color roles, CVA component variants, and conflict-free class merging.
- **VI:** **Hệ thống Design Tokens Tailwind CSS và Kiến trúc Utility Responsive** - Thiết lập kiến trúc design token Tailwind CSS mở rộng linh hoạt bằng CSS custom properties, semantic color roles, biến thể component CVA và gộp class không xung đột.

---

## 1. Overview & Core Capabilities / Tổng quan & Chức năng

This bilingual SEO skill equips AI agents and practitioners with a complete, repeatable execution workflow for **Tailwind CSS Design Tokens and Responsive Utility Architecture** (**Hệ thống Design Tokens Tailwind CSS và Kiến trúc Utility Responsive**):
1. **Input Schema Enforcement / Kiểm tra đầu vào:** Validates 4 required input fields before execution begins.
2. **Structured 5-Step Workflow / Quy trình 5 bước chuẩn:** Guides execution from discovery and standards checks through final deliverable generation.
3. **Guardrails & Quality Gate / Kiểm soát chất lượng:** Enforces domain rules, highlights common failure modes, and provides a 4-item verification checklist.

## 2. When to Use & Sample Prompts / Khi nào sử dụng & Câu lệnh mẫu

- Setting up Tailwind CSS v3 or v4 for a new web application or multi-brand design system.
- Replacing hardcoded hex colors, magic spacing numbers, and inconsistent typography across components with semantic tokens.
- Implementing dark mode, high-contrast themes, or multi-tenant brand theming without duplicating component styles.
- Standardizing variant APIs for buttons, badges, inputs, and cards using Class Variance Authority (CVA) and `tailwind-merge`.

**Sample Prompts (EN / VI):**
- *"Use `web-tailwind-design-token-system` to execute Tailwind CSS Design Tokens and Responsive Utility Architecture for my current project."*
- *"Áp dụng skill `web-tailwind-design-token-system` (Hệ thống Design Tokens Tailwind CSS và Kiến trúc Utility Responsive) cho dự án hiện tại và xuất checklist nghiệm thu."*
- *"Generate the required input template and verification checklist for Tailwind CSS Design Tokens and Responsive Utility Architecture."*

## 3. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn

- Two-tier token hierarchy: map primitive palette/scale values to semantic CSS variables (`--bg-surface`, `--text-primary`, `--border-subtle`).
- Never construct dynamic Tailwind class names via string concatenation (`bg-${color}-500`); use complete static class strings or CSS variables.
- Use `cn()` (`clsx` + `tailwind-merge`) on every reusable UI component so consumer `className` overrides resolve predictably.
- Design mobile-first with fluid spacing/typography scales and consistent breakpoint conventions.

## 4. Required Inputs / Dữ liệu đầu vào

| Input Field | Requirement & Format |
| :--- | :--- |
| **Tailwind Version & Setup** | Tailwind v3 (`tailwind.config.*`) or v4 (`@theme` in CSS), plus PostCSS or Vite plugin configuration. |
| **Brand & Theme Specification** | Color palettes, typography scale, border radii, elevation shadows, and light/dark/brand theme requirements. |
| **Component Inventory** | List of core UI primitives and their required visual variants, sizes, and interactive states. |
| **Browser Support Targets** | Minimum browser versions for CSS features such as `oklch()`, `color-mix()`, and CSS nesting. |

**Sample JSON Payload (`input.json`):**
```json
{
  "Tailwind Version & Setup": "<Tailwind v3 (`tailwind.config.*`) or v4 (`@theme>",
  "Brand & Theme Specification": "<Color palettes, typography scale, border radii, >",
  "Component Inventory": "<List of core UI primitives and their required vi>",
  "Browser Support Targets": "<Minimum browser versions for CSS features such a>"
}
```

## 5. Step-by-Step Workflow / Quy trình thực hiện từng bước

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

## 6. Rules, Formulas & Guardrails / Quy tắc & Định mức kiểm soát

- WCAG Contrast Guardrail: normal text semantic pairs must achieve >= 4.5:1 contrast ratio; large text (>= 18pt or 14pt bold) and UI borders >= 3:1.
- Arbitrary Value Cap: avoid `[...]` arbitrary values for colors, spacing, or font sizes unless it is a one-off layout constraint documented with a comment.
- No Dynamic Interpolation: Tailwind's static scanner requires full class names; map dynamic states via lookup objects (`STATUS_CLASSES[status]`).

## 7. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu

### Common Pitfalls to Avoid
- [!] Using `@apply` heavily across dozens of CSS files, recreating fragile BEM stylesheets and bloating output CSS.
- [!] Forgetting to configure `tailwind-merge` when adding custom `text-*` font-size classes, causing `text-brand` and `text-sm` to conflict.
- [!] Hardcoding `dark:` overrides on every component instead of flipping semantic CSS variables at the theme root.

### Verification Checklist
- [ ] Centralized CSS token stylesheet with light/dark semantic variables.
- [ ] Updated Tailwind v3 config or v4 `@theme` block.
- [ ] Typed `cn()` helper and CVA-powered UI primitive components.
- [ ] Verified contrast compliance and clean production CSS build.

## 8. Installation & Repository Layout / Hướng dẫn Cài đặt & Cấu trúc Kho

### Quick Install / Cài đặt nhanh
```bash
git clone https://github.com/vbc-official/web-tailwind-design-token-system.git
```

- **Antigravity Plugin:** Copy this repository into `%USERPROFILE%\.gemini\config\plugins\web-tailwind-design-token-system` (Windows) or `~/.gemini/config/plugins/web-tailwind-design-token-system` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** Copy `skills/web-tailwind-design-token-system/` into `.agents/skills/web-tailwind-design-token-system` or `.claude/skills/web-tailwind-design-token-system`.

### Repository Layout / Cấu trúc tệp
```text
web-tailwind-design-token-system/
├── SKILL.md                              # Bilingual EN/VI agent instruction specification
├── skills/web-tailwind-design-token-system/SKILL.md         # Plugin-compatible skill path
├── plugin.json                           # Antigravity plugin manifest
├── README.md                             # Bilingual EN/VI user & SEO guide
└── assets/icon.svg
```

## License / Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
