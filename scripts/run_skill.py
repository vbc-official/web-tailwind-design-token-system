#!/usr/bin/env python3
"""Python runner and input validator for web-tailwind-design-token-system."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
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
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
