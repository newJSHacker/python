$ErrorActionPreference = "Stop"
$Root = Split-Path -Parent $PSScriptRoot
Set-Location $Root

$Python = Get-Command python -ErrorAction Stop
$VenvPython = Join-Path $Root ".venv\Scripts\python.exe"

if (-not (Test-Path $VenvPython)) {
    & $Python.Source -m venv (Join-Path $Root ".venv")
}

& $VenvPython -m pip install --upgrade pip --no-index --find-links (Join-Path $Root "vendor\wheels")
& $VenvPython -m pip install --no-index --find-links (Join-Path $Root "vendor\wheels") torch torchvision
& $VenvPython -m pip install --no-index --find-links (Join-Path $Root "vendor\wheels") -r (Join-Path $Root "requirements.txt")

Write-Host "Offline install complete. Activate with: .\.venv\Scripts\Activate.ps1"
