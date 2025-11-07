# Build Whisper.cpp on Windows

param(
    [switch]$UseCMake,
    [switch]$UseMake
)

Write-Host "=== Building Whisper.cpp ===" -ForegroundColor Cyan
Write-Host ""

$whisperDir = "whisper.cpp"

if (-not (Test-Path $whisperDir)) {
    Write-Host "Error: whisper.cpp directory not found" -ForegroundColor Red
    exit 1
}

Set-Location $whisperDir

# Try CMake first if available or requested
if ($UseCMake -or (-not $UseMake)) {
    Write-Host "Attempting CMake build..." -ForegroundColor Yellow
    
    $cmakeAvailable = Get-Command cmake -ErrorAction SilentlyContinue
    
    if ($cmakeAvailable) {
        Write-Host "✓ CMake found" -ForegroundColor Green
        
        # Configure
        Write-Host "Configuring with CMake..." -ForegroundColor Cyan
        cmake -B build -DCMAKE_BUILD_TYPE=Release
        
        if ($LASTEXITCODE -eq 0) {
            # Build
            Write-Host "Building..." -ForegroundColor Cyan
            cmake --build build --config Release
            
            if ($LASTEXITCODE -eq 0) {
                Write-Host ""
                Write-Host "✓ Build successful!" -ForegroundColor Green
                Write-Host ""
                Write-Host "Executable location:"
                
                if (Test-Path "build\bin\Release\whisper-cli.exe") {
                    Write-Host "  build\bin\Release\whisper-cli.exe" -ForegroundColor Green
                } elseif (Test-Path "build\bin\main.exe") {
                    Write-Host "  build\bin\main.exe" -ForegroundColor Green
                } else {
                    Write-Host "  Check build\bin\ directory" -ForegroundColor Yellow
                }
                
                Set-Location ..
                exit 0
            }
        }
        
        Write-Host "✗ CMake build failed" -ForegroundColor Red
    } else {
        Write-Host "✗ CMake not found" -ForegroundColor Yellow
    }
}

# Try Make if requested or CMake failed
if ($UseMake -or $UseCMake) {
    Write-Host ""
    Write-Host "Attempting Make build..." -ForegroundColor Yellow
    
    $makeAvailable = Get-Command make -ErrorAction SilentlyContinue
    
    if ($makeAvailable) {
        Write-Host "✓ Make found" -ForegroundColor Green
        
        make
        
        if ($LASTEXITCODE -eq 0) {
            Write-Host ""
            Write-Host "✓ Build successful!" -ForegroundColor Green
            Write-Host ""
            Write-Host "Executable location:"
            Write-Host "  main.exe" -ForegroundColor Green
            
            Set-Location ..
            exit 0
        }
        
        Write-Host "✗ Make build failed" -ForegroundColor Red
    } else {
        Write-Host "✗ Make not found" -ForegroundColor Yellow
    }
}

Set-Location ..

Write-Host ""
Write-Host "=== Build Failed ===" -ForegroundColor Red
Write-Host ""
Write-Host "To build Whisper.cpp, you need one of:" -ForegroundColor Yellow
Write-Host ""
Write-Host "Option 1: Visual Studio with CMake"
Write-Host "  - Install Visual Studio 2019 or later"
Write-Host "  - Include 'Desktop development with C++'"
Write-Host "  - Run: .\scripts\build_whisper.ps1 -UseCMake"
Write-Host ""
Write-Host "Option 2: MinGW/MSYS2 with Make"
Write-Host "  - Install MSYS2 from https://www.msys2.org/"
Write-Host "  - Run: pacman -S mingw-w64-x86_64-gcc make"
Write-Host "  - Run: .\scripts\build_whisper.ps1 -UseMake"
Write-Host ""
Write-Host "Option 3: Download pre-built binary"
Write-Host "  - Visit: https://github.com/ggerganov/whisper.cpp/releases"
Write-Host "  - Download the Windows binary"
Write-Host "  - Extract to whisper.cpp directory"
Write-Host ""
