# Regenerates the downloadable PDFs (English and Portuguese) using Microsoft Edge.
# Run after every content change:
#   powershell -ExecutionPolicy Bypass -File .\build-pdf.ps1
$ErrorActionPreference = "Stop"

$edge = "${env:ProgramFiles(x86)}\Microsoft\Edge\Application\msedge.exe"
$tempProfile = Join-Path $env:TEMP "resume-pdf-profile"
$targets = @(
  @{ Page = "index.html"; Pdf = "Breno-Baiardi-Resume.pdf" },
  @{ Page = "pt\index.html"; Pdf = "pt\Breno-Baiardi-Curriculo.pdf" }
)

foreach ($target in $targets) {
  $page = ([Uri](Join-Path $PSScriptRoot $target.Page)).AbsoluteUri
  $pdf = Join-Path $PSScriptRoot $target.Pdf
  $started = Get-Date

  $edgeArgs = "--headless --disable-gpu --no-first-run --user-data-dir=`"$tempProfile`" --no-pdf-header-footer --print-to-pdf=`"$pdf`" `"$page`""
  Start-Process -FilePath $edge -ArgumentList $edgeArgs -Wait

  if (-not (Test-Path $pdf) -or (Get-Item $pdf).LastWriteTime -lt $started) {
    throw "The PDF was not generated: $pdf. Close it if it is open and try again."
  }
  Write-Output "PDF saved to $pdf"
}
