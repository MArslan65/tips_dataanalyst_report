# PowerShell helper: convert Markdown report to PDF using pandoc
# Usage: Open PowerShell, activate your environment if needed, then run:
#   .\scripts\convert_to_pdf.ps1

$md = "reports/tips_analysis_report.md"
$out = "reports/tips_analysis_report.pdf"

# Check for pandoc
$pandoc = Get-Command pandoc -ErrorAction SilentlyContinue
if (-not $pandoc) {
    Write-Error "pandoc not found. Please install pandoc and a LaTeX engine (MiKTeX or TeX Live)."
    exit 1
}

# Run pandoc
pandoc $md -o $out --pdf-engine=pdflatex
if ($LASTEXITCODE -eq 0) {
    Write-Host "PDF created:" $out
} else {
    Write-Error "pandoc failed. Check pandoc installation and LaTeX engine. Exit code: $LASTEXITCODE"
}
