# Builds build\leech.exe. Add -Dev for a quick unoptimised build.
param([switch]$Dev)
$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot
New-Item -ItemType Directory -Force build | Out-Null
blood pkg fetch
if ($LASTEXITCODE) { exit $LASTEXITCODE }
if ($Dev) { blood build leech.main --dev -o build\leech-dev.exe } else { blood build leech.main -o build\leech.exe }
exit $LASTEXITCODE
