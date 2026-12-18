#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="004"
SKILL_SLUG="web-tailwind-design-token-system"
REPO_URL="https://github.com/vbc-official/web-tailwind-design-token-system.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Tailwind Version & Setup" "Tailwind v3 (`tailwind.config.*`) or v4 (`@theme` in CSS), plus PostCSS or Vite plugin configuration."
  printf '  - %s: %s\n' "Brand & Theme Specification" "Color palettes, typography scale, border radii, elevation shadows, and light/dark/brand theme requirements."
  printf '  - %s: %s\n' "Component Inventory" "List of core UI primitives and their required visual variants, sizes, and interactive states."
  printf '  - %s: %s\n' "Browser Support Targets" "Minimum browser versions for CSS features such as `oklch()`, `color-mix()`, and CSS nesting."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Centralized CSS token stylesheet with light/dark semantic variables."
  printf '%s\n' "2. [ ] Updated Tailwind v3 config or v4 `@theme` block."
  printf '%s\n' "3. [ ] Typed `cn()` helper and CVA-powered UI primitive components."
  printf '%s\n' "4. [ ] Verified contrast compliance and clean production CSS build."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Define Primitive and Semantic CSS Tokens"
  printf '   - %s\n' "Declare primitive scale variables and semantic role variables under `:root` and `[data-theme='dark']` (or `.dark`) in global CSS."
  printf '   - %s\n' "Ensure semantic token names describe intent (e.g., `--color-danger-bg`, `--color-text-muted`) rather than visual hue."
  printf '%s\n' "2. Wire Tokens into Tailwind Theme Configuration"
  printf '   - %s\n' "Map CSS custom properties into `theme.extend` (v3) or `@theme` (v4) so utilities like `bg-surface` and `text-muted` work natively."
  printf '   - %s\n' "Configure custom font families, z-index layers, and animation keyframes in the central theme rather than ad-hoc arbitrary values."
  printf '%s\n' "3. Build Variant-Driven Component Primitives"
  printf '   - %s\n' "Create a `cn` utility combining `clsx` and `tailwind-merge` (configured with any custom font-size or color groups)."
  printf '   - %s\n' "Define component variants (`intent`, `size`, `state`) using CVA and expose typed `VariantProps`."
  printf '%s\n' "4. Enforce Contrast, Focus, and Responsive Standards"
  printf '   - %s\n' "Apply consistent `focus-visible:outline` / `focus-visible:ring` tokens across all interactive elements."
  printf '   - %s\n' "Audit responsive layouts at 375px, 768px, 1024px, and 1440px to verify spacing rhythm and zero horizontal overflow."
  printf '%s\n' "5. Validate Purging and Linting"
  printf '   - %s\n' "Configure `prettier-plugin-tailwindcss` or ESLint Tailwind rules to enforce class ordering and catch invalid utilities."
  printf '   - %s\n' "Inspect the compiled production CSS bundle size to verify unused utilities are purged cleanly."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "WCAG Contrast Guardrail: normal text semantic pairs must achieve >= 4.5:1 contrast ratio; large text (>= 18pt or 14pt bold) and UI borders >= 3:1."
  printf '  * %s\n' "Arbitrary Value Cap: avoid `[...]` arbitrary values for colors, spacing, or font sizes unless it is a one-off layout constraint documented with a comment."
  printf '  * %s\n' "No Dynamic Interpolation: Tailwind's static scanner requires full class names; map dynamic states via lookup objects (`STATUS_CLASSES[status]`)."
    ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
