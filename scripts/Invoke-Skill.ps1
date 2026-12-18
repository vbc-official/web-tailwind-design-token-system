<#
.SYNOPSIS
PowerShell runner for standalone skill repository web-tailwind-design-token-system.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/web-tailwind-design-token-system'
)

$ErrorActionPreference = 'Stop'
$SkillId = '004'
$SkillSlug = 'web-tailwind-design-token-system'
$RepoUrl = 'https://github.com/vbc-official/web-tailwind-design-token-system.git'

$RequiredInputs = @(
    @{ Field = 'Tailwind Version & Setup'; Detail = 'Tailwind v3 (`tailwind.config.*`) or v4 (`@theme` in CSS), plus PostCSS or Vite plugin configuration.' },
    @{ Field = 'Brand & Theme Specification'; Detail = 'Color palettes, typography scale, border radii, elevation shadows, and light/dark/brand theme requirements.' },
    @{ Field = 'Component Inventory'; Detail = 'List of core UI primitives and their required visual variants, sizes, and interactive states.' },
    @{ Field = 'Browser Support Targets'; Detail = 'Minimum browser versions for CSS features such as `oklch()`, `color-mix()`, and CSS nesting.' }
)
$Checklist = @(
    'Centralized CSS token stylesheet with light/dark semantic variables.',
    'Updated Tailwind v3 config or v4 `@theme` block.',
    'Typed `cn()` helper and CVA-powered UI primitive components.',
    'Verified contrast compliance and clean production CSS build.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Tailwind CSS Design Tokens and Responsive Utility Architecture'
            Category = 'Frontend & Web Engineering'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
