#!/usr/bin/env node
"use strict";

const fs = require("fs");
const path = require("path");

const SKILL_SPEC = {
  "id": "004",
  "slug": "web-tailwind-design-token-system",
  "title": "Tailwind CSS Design Tokens and Responsive Utility Architecture",
  "description": "Establishes a scalable Tailwind CSS design token architecture using CSS custom properties, semantic color roles, CVA component variants, and conflict-free class merging.",
  "category": "Frontend & Web Engineering",
  "language": "en",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Tailwind Version & Setup",
      "detail": "Tailwind v3 (`tailwind.config.*`) or v4 (`@theme` in CSS), plus PostCSS or Vite plugin configuration."
    },
    {
      "field": "Brand & Theme Specification",
      "detail": "Color palettes, typography scale, border radii, elevation shadows, and light/dark/brand theme requirements."
    },
    {
      "field": "Component Inventory",
      "detail": "List of core UI primitives and their required visual variants, sizes, and interactive states."
    },
    {
      "field": "Browser Support Targets",
      "detail": "Minimum browser versions for CSS features such as `oklch()`, `color-mix()`, and CSS nesting."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Define Primitive and Semantic CSS Tokens",
      "actions": [
        "Declare primitive scale variables and semantic role variables under `:root` and `[data-theme='dark']` (or `.dark`) in global CSS.",
        "Ensure semantic token names describe intent (e.g., `--color-danger-bg`, `--color-text-muted`) rather than visual hue."
      ]
    },
    {
      "stepTitle": "Wire Tokens into Tailwind Theme Configuration",
      "actions": [
        "Map CSS custom properties into `theme.extend` (v3) or `@theme` (v4) so utilities like `bg-surface` and `text-muted` work natively.",
        "Configure custom font families, z-index layers, and animation keyframes in the central theme rather than ad-hoc arbitrary values."
      ]
    },
    {
      "stepTitle": "Build Variant-Driven Component Primitives",
      "actions": [
        "Create a `cn` utility combining `clsx` and `tailwind-merge` (configured with any custom font-size or color groups).",
        "Define component variants (`intent`, `size`, `state`) using CVA and expose typed `VariantProps`."
      ]
    },
    {
      "stepTitle": "Enforce Contrast, Focus, and Responsive Standards",
      "actions": [
        "Apply consistent `focus-visible:outline` / `focus-visible:ring` tokens across all interactive elements.",
        "Audit responsive layouts at 375px, 768px, 1024px, and 1440px to verify spacing rhythm and zero horizontal overflow."
      ]
    },
    {
      "stepTitle": "Validate Purging and Linting",
      "actions": [
        "Configure `prettier-plugin-tailwindcss` or ESLint Tailwind rules to enforce class ordering and catch invalid utilities.",
        "Inspect the compiled production CSS bundle size to verify unused utilities are purged cleanly."
      ]
    }
  ],
  "rules": [
    "WCAG Contrast Guardrail: normal text semantic pairs must achieve >= 4.5:1 contrast ratio; large text (>= 18pt or 14pt bold) and UI borders >= 3:1.",
    "Arbitrary Value Cap: avoid `[...]` arbitrary values for colors, spacing, or font sizes unless it is a one-off layout constraint documented with a comment.",
    "No Dynamic Interpolation: Tailwind's static scanner requires full class names; map dynamic states via lookup objects (`STATUS_CLASSES[status]`)."
  ],
  "pitfalls": [
    "Using `@apply` heavily across dozens of CSS files, recreating fragile BEM stylesheets and bloating output CSS.",
    "Forgetting to configure `tailwind-merge` when adding custom `text-*` font-size classes, causing `text-brand` and `text-sm` to conflict.",
    "Hardcoding `dark:` overrides on every component instead of flipping semantic CSS variables at the theme root."
  ],
  "checklist": [
    "Centralized CSS token stylesheet with light/dark semantic variables.",
    "Updated Tailwind v3 config or v4 `@theme` block.",
    "Typed `cn()` helper and CVA-powered UI primitive components.",
    "Verified contrast compliance and clean production CSS build."
  ]
};

function buildTemplate() {
  const tpl = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    tpl[item.field] = "";
  }
  return tpl;
}

function validateInput(payload) {
  const present = [];
  const missing = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const val = payload[item.field];
    if (val === undefined || val === null || String(val).trim() === "") missing.push(item.field);
    else present.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const score = total > 0 ? Math.round((present.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missing.length === 0, readinessPercent: score, presentFields: present, missingFields: missing };
}

function main() {
  const args = process.argv.slice(2);
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const target = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(target, JSON.stringify(buildTemplate(), null, 2) + "\n", "utf8");
    console.log("Created template:", target);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const result = validateInput(JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")));
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  if (args.includes("--checklist")) {
    SKILL_SPEC.checklist.forEach((item, i) => console.log(`${i + 1}. [ ] ${item}`));
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    requiredFields: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (require.main === module) {
  main();
}

module.exports = { SKILL_SPEC, buildTemplate, validateInput };
