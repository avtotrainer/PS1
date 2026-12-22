#Requires -RunAsAdministrator
<#
Copies the VS Code extension set of the current (admin) account
to a student account on the same computer.

Usage:
  powershell -ExecutionPolicy Bypass -File .\Install-StudentExtensions.ps1 -Student STUDENT

STUDENT is the folder name under C:\Users.
Close VS Code in the student account first.
#>
param(
    [Parameter(Mandatory = $true)]
    [string]$Student
)

$studentHome = Join-Path 'C:\Users' $Student
if (-not (Test-Path -LiteralPath $studentHome -PathType Container)) {
    Write-Error "Folder not found: $studentHome"
    exit 1
}

$code = (Get-Command code.cmd -ErrorAction SilentlyContinue).Source
if (-not $code) { $code = 'C:\Program Files\Microsoft VS Code\bin\code.cmd' }
if (-not (Test-Path -LiteralPath $code)) {
    Write-Error 'VS Code (code.cmd) not found.'
    exit 1
}

$target = Join-Path $studentHome '.vscode\extensions'
$failed = @()

foreach ($id in @(& $code --list-extensions)) {
    Write-Host "Installing $id"
    & $code --extensions-dir $target --install-extension $id
    if ($LASTEXITCODE -ne 0) { $failed += $id }
}

if ($failed.Count -gt 0) {
    Write-Warning ("Failed: " + ($failed -join ', '))
    exit 1
}
Write-Host "Done: $target"
