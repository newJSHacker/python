$ErrorActionPreference = "Stop"
$Root = Split-Path -Parent $PSScriptRoot
Set-Location $Root

$VenvPython = Join-Path $Root ".venv\Scripts\python.exe"
if (-not (Test-Path $VenvPython)) {
    python -m venv (Join-Path $Root ".venv")
}

$Wheels = Join-Path $Root "vendor\wheels"
New-Item -ItemType Directory -Force -Path $Wheels | Out-Null

& $VenvPython -m pip install --upgrade pip
& $VenvPython -m pip download -r (Join-Path $Root "requirements-torch.txt") -d $Wheels
& $VenvPython -m pip download -r (Join-Path $Root "requirements.txt") -d $Wheels

Write-Host "Wheels saved to $Wheels"
