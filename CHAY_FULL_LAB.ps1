# Script chạy toàn bộ lab từ đầu đến cuối

Write-Host "╔════════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║     WHISPER.CPP DISTRIBUTED TRANSCRIPTION LAB              ║" -ForegroundColor Cyan
Write-Host "║     Chạy Toàn Bộ Pipeline Tự Động                          ║" -ForegroundColor Cyan
Write-Host "╚════════════════════════════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host ""

# Bước 1: Transcription
Write-Host "📍 BƯỚC 1: Chuyển đổi âm thanh thành văn bản" -ForegroundColor Yellow
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Yellow
python scripts/simulate_transcription.py
Write-Host ""

# Bước 2: Gộp kết quả
Write-Host "📍 BƯỚC 2: Gộp tất cả transcript" -ForegroundColor Yellow
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Yellow
python scripts/concatenate_transcripts.py
Write-Host ""

# Bước 3: Phân tích metrics
Write-Host "📍 BƯỚC 3: Phân tích metrics và tạo báo cáo" -ForegroundColor Yellow
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Yellow
python scripts/analyze_metrics.py
Write-Host ""

# Tổng kết
Write-Host "╔════════════════════════════════════════════════════════════╗" -ForegroundColor Green
Write-Host "║                    ✅ HOÀN THÀNH TẤT CẢ!                   ║" -ForegroundColor Green
Write-Host "╚════════════════════════════════════════════════════════════╝" -ForegroundColor Green
Write-Host ""

Write-Host "📂 Kết quả đã lưu tại:" -ForegroundColor Cyan
Write-Host "   • transcripts/                  (10 file transcript riêng)" -ForegroundColor White
Write-Host "   • transcripts/combined_transcript.txt  (File tổng hợp)" -ForegroundColor White
Write-Host "   • transcripts/metrics_report.json      (Báo cáo JSON)" -ForegroundColor White
Write-Host "   • KET_QUA_LAB.md                       (Báo cáo chi tiết)" -ForegroundColor White
Write-Host ""

Write-Host "📊 Xem kết quả:" -ForegroundColor Cyan
Write-Host "   • Mở file: KET_QUA_LAB.md" -ForegroundColor White
Write-Host "   • Hoặc chạy: Get-Content transcripts\combined_transcript.txt" -ForegroundColor White
Write-Host ""

Write-Host "📚 Tài liệu học tập:" -ForegroundColor Cyan
Write-Host "   • LAB_GUIDE.md           - Hướng dẫn chi tiết" -ForegroundColor White
Write-Host "   • REFLECTION_ANSWERS.md  - Câu trả lời chuyên sâu" -ForegroundColor White
Write-Host "   • README.md              - Tổng quan dự án" -ForegroundColor White
Write-Host ""

# Hiển thị thống kê nhanh
Write-Host "📈 Thống kê nhanh:" -ForegroundColor Cyan
$transcriptCount = (Get-ChildItem transcripts\*.txt | Where-Object { $_.Name -ne "combined_transcript.txt" }).Count
Write-Host "   • File đã xử lý: $transcriptCount" -ForegroundColor White
Write-Host "   • Node sử dụng: 4" -ForegroundColor White

if (Test-Path "transcripts\metrics_report.json") {
    $metrics = Get-Content "transcripts\metrics_report.json" | ConvertFrom-Json
    Write-Host "   • Tổng số từ: $($metrics.summary.total_words)" -ForegroundColor White
    Write-Host "   • Trung bình: $($metrics.summary.avg_words_per_file) từ/file" -ForegroundColor White
}

Write-Host ""
Write-Host "🎉 Chúc mừng! Bạn đã hoàn thành lab thành công!" -ForegroundColor Green
