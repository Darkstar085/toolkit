# Copyright (c) 2027 Sipun Ku Mahanta <sipunkumar85@gmail.com>
param(
    [ValidateSet("gemini", "claude", "codex", "all")]
    [string]$Target = "gemini"
)

$ErrorActionPreference = "Stop"
$RepoRoot = Resolve-Path (Join-Path $PSScriptRoot "..")
$RulesFile = Join-Path $RepoRoot "rules\AGENTS.md"
$SkillsDir = Join-Path $RepoRoot "skills"

function Sync-Target([string]$Name, [string]$RulesDest, [string]$SkillsDest) {
    $rulesParent = Split-Path -Parent $RulesDest
    New-Item -ItemType Directory -Force -Path $rulesParent, $SkillsDest | Out-Null
    Copy-Item -Force $RulesFile $RulesDest

    Get-ChildItem -Directory $SkillsDir | ForEach-Object {
        $dest = Join-Path $SkillsDest $_.Name
        if (Test-Path $dest) { Remove-Item -Recurse -Force $dest }
        Copy-Item -Recurse -Force $_.FullName $dest
    }

    Write-Host "Synced [$Name]:"
    Write-Host "  rules  -> $RulesDest"
    Write-Host "  skills -> $SkillsDest"
}

$targets = if ($Target -eq "all") { @("gemini", "claude", "codex") } else { @($Target) }

foreach ($t in $targets) {
    switch ($t) {
        "gemini" { Sync-Target "gemini" "$HOME\.gemini\GEMINI.md" "$HOME\.gemini\config\skills" }
        "claude" { Sync-Target "claude" "$HOME\.claude\CLAUDE.md" "$HOME\.claude\skills" }
        "codex"  { Sync-Target "codex"  "$HOME\.codex\AGENTS.md"  "$HOME\.codex\skills" }
    }
}
