# Builds build\leech.exe. Add -Dev for a quick unoptimised build.
param([switch]$Dev)
$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot
New-Item -ItemType Directory -Force build | Out-Null
blood pkg fetch
if ($LASTEXITCODE) { exit $LASTEXITCODE }
# Puts the C++ runtime inside the program, because a fresh Windows has no VCRUNTIME140.dll.
# Blood has no option for it yet: https://github.com/anomalyco/blood/issues/1470
$link = $env:LINK
$env:LINK = "libcmt.lib libvcruntime.lib /NODEFAULTLIB:libucrt $link".Trim()
try {
    if ($Dev) { blood build leech.main --dev -o build\leech-dev.exe } else { blood build leech.main -o build\leech.exe }
    $code = $LASTEXITCODE
} finally { $env:LINK = $link }
exit $code
