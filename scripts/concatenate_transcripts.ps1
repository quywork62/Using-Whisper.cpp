# Concatenate all transcripts into a single file (PowerShell)

param(
    [string]$OutputDir = "transcripts",
    [string]$FinalOutput = "transcripts\combined_transcript.txt"
)

Write-Host "=== Concatenating Transcripts ===" -ForegroundColor Cyan

# Create header
$header = @"
Combined Whisper Transcription Results
Generated: $(Get-Date)
=====================================

"@

Set-Content -Path $FinalOutput -Value $header

# Get all transcript files except the combined one
$transcripts = Get-ChildItem -Path $OutputDir -Filter "*.txt" | 
    Where-Object { $_.Name -ne "combined_transcript.txt" }

# Concatenate all transcript files
foreach ($transcript in $transcripts) {
    Add-Content -Path $FinalOutput -Value "`n=== $($transcript.Name) ==="
    Get-Content -Path $transcript.FullName | Add-Content -Path $FinalOutput
    Add-Content -Path $FinalOutput -Value ""
}

Write-Host "Combined transcript saved to: $FinalOutput" -ForegroundColor Green
Write-Host ""
Write-Host "=== Transcript Statistics ===" -ForegroundColor Cyan

$content = Get-Content -Path $FinalOutput -Raw
$wordCount = ($content -split '\s+').Count
$lineCount = (Get-Content -Path $FinalOutput).Count

Write-Host "Total files processed: $($transcripts.Count)"
Write-Host "Total words: $wordCount"
Write-Host "Total lines: $lineCount"
