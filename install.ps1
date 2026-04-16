#Requires -Version 5.1
<#
.SYNOPSIS
  Installs Cursor chip design rules into a target project directory.

.DESCRIPTION
  Copies all .mdc rule files from this repository's rules/ directory
  into <target>/.cursor/rules/ so that Cursor IDE automatically loads
  domain-specific chip design knowledge when editing relevant files.

.PARAMETER TargetDir
  Path to the project directory where rules should be installed.
  Defaults to the current working directory.

.EXAMPLE
  .\install.ps1
  .\install.ps1 -TargetDir C:\projects\my-chip-design
#>
[CmdletBinding()]
param(
    [string]$TargetDir = (Get-Location).Path
)
Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

$ScriptDir = $PSScriptRoot
$RulesSrc  = Join-Path $ScriptDir "rules"
$RulesDst  = Join-Path $TargetDir ".cursor\rules"

if (-not (Test-Path $RulesSrc)) {
    Write-Error "rules\ directory not found in $ScriptDir"
    exit 1
}

$RuleFiles = Get-ChildItem -Path $RulesSrc -Filter "*.mdc"
if ($RuleFiles.Count -eq 0) {
    Write-Error "No .mdc files found in $RulesSrc"
    exit 1
}

Write-Host ""
Write-Host "======================================================" -ForegroundColor Cyan
Write-Host "  Cursor Chip Design Rules Installer" -ForegroundColor Cyan
Write-Host "======================================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Source : $RulesSrc"
Write-Host "Target : $RulesDst"
Write-Host "Rules  : $($RuleFiles.Count) files"
Write-Host ""

if (-not (Test-Path $RulesDst)) {
    New-Item -ItemType Directory -Path $RulesDst -Force | Out-Null
}

$Installed = 0
foreach ($f in $RuleFiles) {
    Copy-Item $f.FullName -Destination $RulesDst -Force
    Write-Host "  [OK] $($f.Name)" -ForegroundColor Green
    $Installed++
}

Write-Host ""
Write-Host "Done! $Installed rule files installed to $RulesDst" -ForegroundColor Green
Write-Host ""
Write-Host "The rules will activate automatically when you:"
Write-Host "  - Open .sv/.v files    -> RTL Design rules"
Write-Host "  - Open tb/*_tb.sv      -> Verification rules"
Write-Host "  - Open .sdc files      -> STA/Synthesis rules"
Write-Host "  - Open fpga/*.xdc      -> FPGA rules"
Write-Host "  - ... and more (see README.md for full list)"
Write-Host ""
Write-Host "Overview rule (chip-design-overview) is always active."
