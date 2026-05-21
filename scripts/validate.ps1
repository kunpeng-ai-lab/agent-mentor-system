param(
  [string]$Root = (Split-Path -Parent $PSScriptRoot)
)

# CDX: lightweight validation for the Agent Mentor System project.
$ErrorActionPreference = "Stop"

$required = @(
  "README.md",
  "ROADMAP.md",
  "LICENSE",
  "docs\mentor-student-sop.md",
  "rules\attribution.md",
  "rules\diagnostics.md",
  "rules\long-task-safety.md",
  "skills\mentor-agent\SKILL.md",
  "skills\student-agent\SKILL.md",
  "templates\handoff.md",
  "templates\lesson.md"
)

foreach ($path in $required) {
  $full = Join-Path $Root $path
  if (-not (Test-Path $full)) {
    throw "Missing required file: $path"
  }
}

$skillFiles = @(
  (Join-Path $Root "skills\mentor-agent\SKILL.md"),
  (Join-Path $Root "skills\student-agent\SKILL.md")
)

foreach ($skill in $skillFiles) {
  $text = Get-Content $skill -Raw
  if ($text -notmatch '(?s)^---\s*.*name:\s*.+.*description:\s*.+.*---') {
    throw "Invalid skill frontmatter: $skill"
  }
}

Write-Output "Agent Mentor System validation passed."
