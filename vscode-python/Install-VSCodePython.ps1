<#
Installs the Microsoft Python extension (ms-python.python) in VS Code.

No parameters     - current account, no admin rights needed.
-Student STUDENT  - student account on this computer (folder name under C:\Users).
                    Run as administrator, close VS Code in the student account first.
#>
param(
    [string]$Student
)

$code = @(
    (Get-Command code.cmd -ErrorAction SilentlyContinue).Source
    "$env:ProgramFiles\Microsoft VS Code\bin\code.cmd"
    "$env:LOCALAPPDATA\Programs\Microsoft VS Code\bin\code.cmd"
) | Where-Object { $_ -and (Test-Path -LiteralPath $_) } | Select-Object -First 1
if (-not $code) { throw 'VS Code (code.cmd) not found.' }

$codeArgs = @('--install-extension', 'ms-python.python')
if ($Student) {
    $studentHome = "C:\Users\$Student"
    if (-not (Test-Path -LiteralPath $studentHome -PathType Container)) {
        throw "Folder not found: $studentHome"
    }
    $codeArgs = @('--extensions-dir', "$studentHome\.vscode\extensions") + $codeArgs
}

& $code @codeArgs
if ($LASTEXITCODE -ne 0) { throw "VS Code returned error code $LASTEXITCODE" }
Write-Host 'Done: ms-python.python'
