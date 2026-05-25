# /status installer (Windows PowerShell)
#
# Copies the status skill into $HOME\.claude\skills\status\ so Claude Code can find it.
#
# Usage:
#   irm https://raw.githubusercontent.com/rico2035/claude-skill-status/main/install.ps1 | iex
#
# Local usage (from a cloned checkout):
#   powershell -ExecutionPolicy Bypass -File install.ps1
#   powershell -ExecutionPolicy Bypass -File install.ps1 -Force
#
# Built by Ric S Kolluri at Novatar.ai. MIT licensed. See LICENSE.

[CmdletBinding()]
param(
    [switch]$Force,
    [string]$RepoOwner = $(if ($env:STATUS_REPO_OWNER) { $env:STATUS_REPO_OWNER } else { 'rico2035' }),
    [string]$RepoName  = $(if ($env:STATUS_REPO_NAME)  { $env:STATUS_REPO_NAME }  else { 'claude-skill-status' }),
    [string]$RepoRef   = $(if ($env:STATUS_REPO_REF)   { $env:STATUS_REPO_REF }   else { 'main' })
)

$ErrorActionPreference = 'Stop'

function Write-Title($msg) { Write-Host $msg -ForegroundColor White }
function Write-Ok($msg)    { Write-Host $msg -ForegroundColor Green }
function Write-Warn2($msg) { Write-Host $msg -ForegroundColor Yellow }
function Write-Err($msg)   { Write-Host $msg -ForegroundColor Red }

Write-Title "/status installer"
Write-Host ""

$SkillsDir = Join-Path $HOME ".claude\skills"
$TargetDir = Join-Path $SkillsDir "status"

# 1. Ensure skills directory exists
if (-not (Test-Path -LiteralPath $SkillsDir)) {
    Write-Host "Creating $SkillsDir"
    New-Item -ItemType Directory -Path $SkillsDir -Force | Out-Null
}

# 2. Overwrite check
if (Test-Path -LiteralPath $TargetDir) {
    if (-not $Force) {
        Write-Warn2 "$TargetDir already exists."
        $reply = Read-Host "Overwrite? [y/N]"
        if ($reply -notmatch '^(y|Y|yes|YES)$') {
            Write-Host "Aborted. Re-run with -Force to skip this prompt."
            exit 0
        }
    }
    Write-Host "Removing existing $TargetDir"
    Remove-Item -LiteralPath $TargetDir -Recurse -Force
}

# 3. Decide source: local checkout vs. remote download
$ScriptDir = $null
if ($PSCommandPath) {
    $ScriptDir = Split-Path -Parent $PSCommandPath
}
$LocalStatus = if ($ScriptDir) { Join-Path $ScriptDir 'status' } else { $null }

if ($LocalStatus -and (Test-Path -LiteralPath $LocalStatus)) {
    Write-Host "Installing from local checkout at $ScriptDir"
    Copy-Item -LiteralPath $LocalStatus -Destination $TargetDir -Recurse
} else {
    $ZipUrl = "https://codeload.github.com/$RepoOwner/$RepoName/zip/$RepoRef"
    Write-Host "Downloading $ZipUrl"
    $TmpDir = New-Item -ItemType Directory -Path (Join-Path $env:TEMP "status-install-$([guid]::NewGuid().ToString('N'))") -Force
    try {
        $ZipPath = Join-Path $TmpDir.FullName 'status.zip'
        try {
            Invoke-WebRequest -Uri $ZipUrl -OutFile $ZipPath -UseBasicParsing
        } catch {
            Write-Err "Download failed. Check the repo owner/name/ref."
            Write-Err "  owner = $RepoOwner"
            Write-Err "  name  = $RepoName"
            Write-Err "  ref   = $RepoRef"
            exit 1
        }
        Expand-Archive -LiteralPath $ZipPath -DestinationPath $TmpDir.FullName -Force
        $Extracted = Get-ChildItem -LiteralPath $TmpDir.FullName -Directory | Where-Object { $_.Name -like "$RepoName-*" } | Select-Object -First 1
        if (-not $Extracted -or -not (Test-Path -LiteralPath (Join-Path $Extracted.FullName 'status'))) {
            Write-Err "Extracted archive did not contain a status/ folder."
            exit 1
        }
        Copy-Item -LiteralPath (Join-Path $Extracted.FullName 'status') -Destination $TargetDir -Recurse
    } finally {
        if (Test-Path -LiteralPath $TmpDir.FullName) {
            Remove-Item -LiteralPath $TmpDir.FullName -Recurse -Force -ErrorAction SilentlyContinue
        }
    }
}

# 4. Final report
Write-Ok "Installed status to $TargetDir"
Write-Host ""
Write-Title "Next steps"
Write-Host "  1. Open any project in Claude Code."
Write-Host "  2. Type:  /status"
Write-Host "     (or say 'give me an update', 'where are we', 'what did we ship')"
Write-Host ""
Write-Title "What you get"
Write-Host "  A terse TLDR snapshot of your session: shipped, committed, pending, next step."
Write-Host "  Or 'Nothing pending. Ready for new task.' if the session is done."
Write-Host ""
Write-Title "License"
Write-Host "  MIT, attribution required. Mention 'Built by Ric S Kolluri at Novatar.ai' in any"
Write-Host "  derivative skill or product. See LICENSE in this repo."
