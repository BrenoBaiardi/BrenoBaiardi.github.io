# Regenerates the downloadable PDF from index.html using Microsoft Edge.
# Run after every content change:
#   powershell -ExecutionPolicy Bypass -File .\build-pdf.ps1
$ErrorActionPreference = "Stop"

$edge = "${env:ProgramFiles(x86)}\Microsoft\Edge\Application\msedge.exe"
$page = ([Uri](Join-Path $PSScriptRoot "index.html")).AbsoluteUri
$pdf = Join-Path $PSScriptRoot "Breno-Baiardi-Resume.pdf"
$tempProfile = Join-Path $env:TEMP "resume-pdf-profile"
$started = Get-Date

$edgeArgs = "--headless --disable-gpu --no-first-run --user-data-dir=`"$tempProfile`" --no-pdf-header-footer --print-to-pdf=`"$pdf`" `"$page`""
Start-Process -FilePath $edge -ArgumentList $edgeArgs -Wait

if (-not (Test-Path $pdf) -or (Get-Item $pdf).LastWriteTime -lt $started) {
  throw "The PDF was not generated. Close it if it is open and try again."
}
Write-Output "PDF saved to $pdf"
