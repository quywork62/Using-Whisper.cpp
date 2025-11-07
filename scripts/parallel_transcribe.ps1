# Parallel Whisper Transcription Script (PowerShell)
# Distributes audio files across multiple nodes for parallel processing

param(
    [int]$NumNodes = 4,
    [string]$ModelPath = "whisper.cpp\models\ggml-tiny.en.bin",
    [string]$AudioDir = "audio_samples",
    [string]$OutputDir = "transcripts",
    [string]$WhisperExe = "whisper.cpp\main.exe"
)

# Create output directory if it doesn't exist
New-Item -ItemType Directory -Force -Path $OutputDir | Out-Null

# Get list of audio files
$audioFiles = Get-ChildItem -Path $AudioDir -Filter "*.wav"
$totalFiles = $audioFiles.Count

Write-Host "=== Whisper.cpp Parallel Transcription ===" -ForegroundColor Cyan
Write-Host "Total audio files: $totalFiles"
Write-Host "Number of nodes: $NumNodes"
Write-Host "Files per node: $([Math]::Ceiling($totalFiles / $NumNodes))"
Write-Host ""

# Function to process a batch of files on a node
function Process-Node {
    param(
        [int]$NodeId,
        [array]$Files
    )
    
    Write-Host "[Node $NodeId] Starting transcription of $($Files.Count) files..." -ForegroundColor Green
    
    foreach ($audioFile in $Files) {
        $filename = $audioFile.BaseName
        $outputFile = Join-Path $OutputDir "${filename}_node${NodeId}.txt"
        
        Write-Host "[Node $NodeId] Processing: $filename"
        
        # Run whisper transcription
        $args = @(
            "-m", $ModelPath,
            "-f", $audioFile.FullName,
            "-otxt",
            "-of", (Join-Path $OutputDir "${filename}_node${NodeId}")
        )
        
        try {
            & $WhisperExe $args 2>&1 | Out-Null
            
            # Add metadata
            Add-Content -Path $outputFile -Value "`n---"
            Add-Content -Path $outputFile -Value "Processed by: Node $NodeId"
            Add-Content -Path $outputFile -Value "Source file: $($audioFile.FullName)"
            Add-Content -Path $outputFile -Value "Timestamp: $(Get-Date)"
        }
        catch {
            Write-Host "[Node $NodeId] Error processing $filename : $_" -ForegroundColor Red
        }
    }
    
    Write-Host "[Node $NodeId] Completed!" -ForegroundColor Green
}

# Split files across nodes
$filesPerNode = [Math]::Ceiling($totalFiles / $NumNodes)
$jobs = @()

for ($node = 1; $node -le $NumNodes; $node++) {
    $startIdx = ($node - 1) * $filesPerNode
    $nodeFiles = $audioFiles | Select-Object -Skip $startIdx -First $filesPerNode
    
    if ($nodeFiles.Count -gt 0) {
        # Start background job for each node
        $jobs += Start-Job -ScriptBlock {
            param($NodeId, $Files, $ModelPath, $OutputDir, $WhisperExe)
            
            foreach ($audioFile in $Files) {
                $filename = $audioFile.BaseName
                $outputFile = Join-Path $OutputDir "${filename}_node${NodeId}.txt"
                
                $args = @(
                    "-m", $ModelPath,
                    "-f", $audioFile.FullName,
                    "-otxt",
                    "-of", (Join-Path $OutputDir "${filename}_node${NodeId}")
                )
                
                try {
                    & $WhisperExe $args 2>&1 | Out-Null
                    
                    Add-Content -Path $outputFile -Value "`n---"
                    Add-Content -Path $outputFile -Value "Processed by: Node $NodeId"
                    Add-Content -Path $outputFile -Value "Source file: $($audioFile.FullName)"
                    Add-Content -Path $outputFile -Value "Timestamp: $(Get-Date)"
                }
                catch {
                    Write-Output "Error: $_"
                }
            }
        } -ArgumentList $node, $nodeFiles, $ModelPath, $OutputDir, $WhisperExe
    }
}

# Wait for all jobs to complete
Write-Host ""
Write-Host "Waiting for all nodes to complete..." -ForegroundColor Yellow
$jobs | Wait-Job | Receive-Job
$jobs | Remove-Job

Write-Host ""
Write-Host "=== Transcription Complete ===" -ForegroundColor Cyan
Write-Host "Output files saved to: $OutputDir"
