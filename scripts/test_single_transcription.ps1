# Test single transcription to verify setup

param(
    [string]$ModelPath = "whisper.cpp\models\ggml-tiny.en.bin",
    [string]$AudioFile = "whisper.cpp\samples\jfk.wav",
    [string]$WhisperExe = "whisper.cpp\main.exe"
)

Write-Host "=== Testing Whisper.cpp Setup ===" -ForegroundColor Cyan
Write-Host ""

# Check if files exist
$checks = @(
    @{Name="Whisper executable"; Path=$WhisperExe},
    @{Name="Model file"; Path=$ModelPath},
    @{Name="Audio file"; Path=$AudioFile}
)

$allGood = $true
foreach ($check in $checks) {
    if (Test-Path $check.Path) {
        Write-Host "✓ $($check.Name) found" -ForegroundColor Green
    } else {
        Write-Host "✗ $($check.Name) NOT found: $($check.Path)" -ForegroundColor Red
        $allGood = $false
    }
}

Write-Host ""

if (-not $allGood) {
    Write-Host "Setup incomplete. Please ensure:" -ForegroundColor Yellow
    Write-Host "1. Whisper.cpp is compiled (run 'make' or build with CMake)"
    Write-Host "2. Model is downloaded (run download-ggml-model script)"
    Write-Host "3. Sample audio file exists"
    exit 1
}

Write-Host "Running test transcription..." -ForegroundColor Cyan
Write-Host ""

# Run transcription
$outputFile = "test_transcript"
$args = @(
    "-m", $ModelPath,
    "-f", $AudioFile,
    "-otxt",
    "-of", $outputFile
)

try {
    & $WhisperExe $args
    
    if (Test-Path "$outputFile.txt") {
        Write-Host ""
        Write-Host "=== Transcription Result ===" -ForegroundColor Green
        Get-Content "$outputFile.txt"
        Write-Host ""
        Write-Host "✓ Test successful!" -ForegroundColor Green
        Write-Host "You can now run the parallel transcription scripts."
    } else {
        Write-Host "✗ Transcription failed - no output file generated" -ForegroundColor Red
    }
}
catch {
    Write-Host "✗ Error running whisper: $_" -ForegroundColor Red
}
