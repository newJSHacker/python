# Join split zip parts created for GitHub's 100MB file limit.
$ErrorActionPreference = "Stop"
$Root = Split-Path -Parent $PSScriptRoot
$PartsDir = Join-Path $Root "offline-zip"
$OutFile = Join-Path $Root "offline-python-env.zip"

$parts = Get-ChildItem -Path $PartsDir -Filter "offline-python-env.zip.part*" | Sort-Object Name
if (-not $parts) {
    throw "No zip parts found in $PartsDir"
}

if (Test-Path $OutFile) {
    Remove-Item $OutFile -Force
}

$copyArgs = ($parts | ForEach-Object { '"' + $_.FullName + '"' }) -join '+'
cmd /c "copy /b $copyArgs `"$OutFile`""
if ($LASTEXITCODE -ne 0) {
    throw "Failed to join zip parts"
}

Write-Host "Wrote $OutFile"
Write-Host "Extract, then run: .\scripts\install_offline.ps1"
