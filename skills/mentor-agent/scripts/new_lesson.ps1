param(
  [Parameter(Mandatory = $true)]
  [string]$Title,
  [Parameter(Mandatory = $true)]
  [string]$Body,
  [string]$OutDir = ".\lessons"
)

# CDX: create a signed lesson draft for student agents.
$ErrorActionPreference = "Stop"

function Convert-ToSlug([string]$Text) {
  $slug = $Text.ToLowerInvariant() -replace '[^a-z0-9]+', '-'
  $slug = $slug.Trim('-')
  if (-not $slug) { $slug = "lesson" }
  $slug
}

New-Item -ItemType Directory -Force -Path $OutDir | Out-Null
$stamp = Get-Date -Format "yyyyMMdd-HHmmss"
$path = Join-Path $OutDir "$stamp-$(Convert-ToSlug $Title).md"

Set-Content -Path $path -Encoding UTF8 -Value @(
  "<!-- CDX: mentor-created lesson draft. -->",
  "",
  "# $Title",
  "",
  "Created: $(Get-Date -Format o)",
  "",
  $Body
)

Write-Output $path

