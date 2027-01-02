param(
 [ValidateSet("codex","antigravity","claude","cursor","gemini","opencode","all")][string]$Target="all",
 [ValidateSet("project","user")][string]$Scope="project",
 [string]$ProjectRoot=(Get-Location).Path
)
$ErrorActionPreference="Stop"
$RepoRoot=$PSScriptRoot
$Source=Join-Path $RepoRoot "skills/seo-audit-agents"
if (-not (Test-Path (Join-Path $Source "SKILL.md"))) { throw "No se encontró SKILL.md" }
$Base=if ($Scope -eq "user") { $HOME } else { (Resolve-Path $ProjectRoot).Path }
$OpenCodeAgentPath=if ($Scope -eq "user") { ".config/opencode/agents" } else { ".opencode/agents" }
$AntigravityAgentPath=if ($Scope -eq "user") { ".gemini/config/agents" } else { ".agents/agents" }

$SkillMap=@{
 codex=".agents/skills/seo-audit-agents"
 claude=".claude/skills/seo-audit-agents"
 cursor=".cursor/skills/seo-audit-agents"
 gemini=".gemini/skills/seo-audit-agents"
 opencode=".opencode/skills/seo-audit-agents"
 antigravity=".agents/skills/seo-audit-agents"
}
$AgentMap=@{
 codex=".codex/agents"
 claude=".claude/agents"
 cursor=".cursor/agents"
 gemini=".gemini/agents"
 opencode=$OpenCodeAgentPath
 antigravity=$AntigravityAgentPath
}
$Names=if ($Target -eq "all") { @("codex","antigravity","claude","cursor","gemini","opencode") } else { @($Target) }

foreach ($Name in $Names) {
 $SkillDestination=Join-Path $Base $SkillMap[$Name]
 if (Test-Path $SkillDestination) {
  Write-Warning "Skill existente, no se sobrescribe: $SkillDestination"
 } else {
  New-Item -ItemType Directory -Force -Path (Split-Path -Parent $SkillDestination) | Out-Null
  Copy-Item -Recurse $Source $SkillDestination
  Write-Host "Skill instalada: $SkillDestination"
 }

 $AgentSource=Join-Path $RepoRoot $AgentMap[$Name]
 $AgentDestination=Join-Path $Base $AgentMap[$Name]
 if (-not (Test-Path $AgentSource)) { throw "No existe el origen de agentes: $AgentSource" }
 New-Item -ItemType Directory -Force -Path $AgentDestination | Out-Null
 Get-ChildItem -File $AgentSource | ForEach-Object {
  $DestinationFile=Join-Path $AgentDestination $_.Name
  if (Test-Path $DestinationFile) {
   Write-Warning "Agente existente, no se sobrescribe: $DestinationFile"
  } else {
   Copy-Item $_.FullName $DestinationFile
   Write-Host "Agente $Name instalado: $DestinationFile"
  }
 }
}
