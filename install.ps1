param(
 [ValidateSet("codex","claude","cursor","gemini","opencode","all")][string]$Target="all",
 [ValidateSet("project","user")][string]$Scope="project",
 [string]$ProjectRoot=(Get-Location).Path
)
$ErrorActionPreference="Stop"
$RepoRoot=Split-Path -Parent $PSScriptRoot
$Source=Join-Path $RepoRoot "skills/seo-audit-agents"
if (-not (Test-Path (Join-Path $Source "SKILL.md"))) { throw "No se encontró SKILL.md" }
$Base=if ($Scope -eq "user") { $HOME } else { (Resolve-Path $ProjectRoot).Path }
$Map=@{
 codex=".agents/skills/seo-audit-agents"
 claude=".claude/skills/seo-audit-agents"
 cursor=".cursor/skills/seo-audit-agents"
 gemini=".gemini/skills/seo-audit-agents"
 opencode=".opencode/skills/seo-audit-agents"
}
$Names=if ($Target -eq "all") { @("codex","claude","cursor","gemini","opencode") } else { @($Target) }
foreach ($Name in $Names) {
 $Destination=Join-Path $Base $Map[$Name]
 if (Test-Path $Destination) { Write-Warning "Ya existe, no se sobrescribe: $Destination"; continue }
 New-Item -ItemType Directory -Force -Path (Split-Path -Parent $Destination) | Out-Null
 Copy-Item -Recurse $Source $Destination
 Write-Host "Instalada: $Destination"
}
