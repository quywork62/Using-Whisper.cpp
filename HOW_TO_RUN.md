# 🚀 How to Run - Whisper.cpp Distributed Transcription Lab

## English Version

### 📋 Prerequisites

**Required:**
- Python 3.7 or higher
- Git (already installed if you cloned this repo)

**Optional (for real Whisper.cpp):**
- CMake or Make
- C++ compiler (GCC, Clang, or MSVC)

### 🖥️ Platform-Specific Instructions

---

## Windows

### Method 1: Run Complete Lab (Recommended)

Open PowerShell and run:

```powershell
.\CHAY_FULL_LAB.ps1
```

### Method 2: Step by Step

```powershell
# Step 1: Transcription
python scripts/simulate_transcription.py

# Step 2: Concatenate results
python scripts/concatenate_transcripts.py

# Step 3: Analyze metrics
python scripts/analyze_metrics.py
```

### Expected Output (Windows)

```
╔════════════════════════════════════════════════════════════╗
║     WHISPER.CPP DISTRIBUTED TRANSCRIPTION LAB              ║
║     Chạy Toàn Bộ Pipeline Tự Động                          ║
╚════════════════════════════════════════════════════════════╝

📍 BƯỚC 1: Chuyển đổi âm thanh thành văn bản
============================================================
🎙️  MÔ PHỎNG WHISPER TRANSCRIPTION
============================================================
Tổng số file: 10
Số node: 4
File mỗi node: ~2

📍 Node 1 - Xử lý 3 file:
[Node 1] Đang xử lý: jfk_1
[Node 1] ✓ Hoàn thành: jfk_1
...

============================================================
✅ HOÀN THÀNH!
============================================================
Đã xử lý: 10 file
Thời gian: 7.32 giây
```


---

## macOS

### Method 1: Run Complete Lab (Recommended)

Open Terminal and run:

```bash
# Make scripts executable
chmod +x scripts/*.sh

# Run the lab
python3 scripts/simulate_transcription.py
python3 scripts/concatenate_transcripts.py
python3 scripts/analyze_metrics.py
```

### Method 2: Using Bash Scripts

```bash
# Make scripts executable
chmod +x scripts/*.sh

# Run transcription
./scripts/parallel_transcribe.sh 4

# Concatenate results
./scripts/concatenate_transcripts.sh
```

### Expected Output (macOS)

```
============================================================
🎙️  MÔ PHỎNG WHISPER TRANSCRIPTION
============================================================
Tổng số file: 10
Số node: 4

📍 Node 1 - Xử lý 3 file:
[Node 1] Đang xử lý: jfk_1
[Node 1] ✓ Hoàn thành: jfk_1
[Node 1] Đang xử lý: jfk_10
[Node 1] ✓ Hoàn thành: jfk_10
...

✅ HOÀN THÀNH!
Đã xử lý: 10 file
Thời gian: 7.32 giây
```

---

## Linux (Ubuntu/Debian)

### Method 1: Run Complete Lab (Recommended)

```bash
# Make scripts executable
chmod +x scripts/*.sh

# Run Python scripts
python3 scripts/simulate_transcription.py
python3 scripts/concatenate_transcripts.py
python3 scripts/analyze_metrics.py
```

### Method 2: Using Bash Scripts

```bash
# Make scripts executable
chmod +x scripts/*.sh

# Run transcription with 4 nodes
./scripts/parallel_transcribe.sh 4

# Concatenate results
./scripts/concatenate_transcripts.sh
```

### Expected Output (Linux)

```
============================================================
WHISPER TRANSCRIPTION METRICS REPORT
============================================================

Total Files Processed: 10
Total Words: 1210
Total Characters: 6220
Average Words per File: 121.00

============================================================
NODE DISTRIBUTION
============================================================
Node 1:
  Files Processed: 3
  Total Words: 363
  Avg Words/File: 121.00
...
```

---

## 📊 Output Files

After running the lab, you will find these files:

```
transcripts/
├── jfk_1_node1.txt          (121 words)
├── jfk_2_node1.txt          (121 words)
├── jfk_3_node2.txt          (121 words)
├── jfk_4_node2.txt          (121 words)
├── jfk_5_node2.txt          (121 words)
├── jfk_6_node3.txt          (121 words)
├── jfk_7_node3.txt          (121 words)
├── jfk_8_node4.txt          (121 words)
├── jfk_9_node4.txt          (121 words)
├── jfk_10_node1.txt         (121 words)
├── combined_transcript.txt  (1,378 words - COMBINED)
└── metrics_report.json      (Detailed metrics)
```

### Sample Transcript Content

```
And so, my fellow Americans, ask not what your country can do for you, 
ask what you can do for your country.

My fellow citizens of the world, ask not what America will do for you, 
but what together we can do for the freedom of man.

---
Processed by: Node 1
Source file: audio_samples\jfk_1.wav
Timestamp: 2025-11-07 13:55:33.233624
```

---

## 🔍 Viewing Results

### View Combined Transcript

**Windows:**
```powershell
Get-Content transcripts\combined_transcript.txt
```

**macOS/Linux:**
```bash
cat transcripts/combined_transcript.txt
```

### View Metrics Report

**Windows:**
```powershell
Get-Content transcripts\metrics_report.json
```

**macOS/Linux:**
```bash
cat transcripts/metrics_report.json
```

### View Summary

**All Platforms:**
```bash
# English
cat TOM_TAT_KET_QUA.txt

# Vietnamese
cat BAT_DAU_O_DAY.txt
```

---

## ⚙️ Advanced Options

### Change Number of Nodes

**Windows:**
```powershell
# Edit CHAY_FULL_LAB.ps1 or run directly
python scripts/simulate_transcription.py  # Default: 4 nodes
```

**macOS/Linux:**
```bash
# Run with different number of nodes
./scripts/parallel_transcribe.sh 8  # Use 8 nodes
```

### Process More Audio Files

1. Copy your `.wav` files to `audio_samples/` directory
2. Run the lab again
3. All files will be processed automatically

---

## 🐛 Troubleshooting

### Python Not Found

**Windows:**
```powershell
# Install Python from python.org
# Or use Microsoft Store
```

**macOS:**
```bash
# Install using Homebrew
brew install python3
```

**Linux:**
```bash
# Ubuntu/Debian
sudo apt-get install python3

# Fedora/RHEL
sudo dnf install python3
```

### Permission Denied (macOS/Linux)

```bash
chmod +x scripts/*.sh
chmod +x scripts/*.py
```

### Script Execution Policy (Windows)

```powershell
# Run as Administrator
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

---

## 📚 Documentation

- **README.md** - Project overview
- **QUICK_START.md** - Quick start guide
- **LAB_GUIDE.md** - Detailed lab instructions
- **REFLECTION_ANSWERS.md** - In-depth answers to 5 key questions
- **KET_QUA_LAB.md** - Detailed results report
- **BAT_DAU_O_DAY.txt** - Getting started (Vietnamese)
- **TOM_TAT_KET_QUA.txt** - Results summary (Vietnamese)

---

## ✅ Success Indicators

You'll know the lab ran successfully when you see:

✓ **10 transcript files** created in `transcripts/` directory
✓ **combined_transcript.txt** with all results merged
✓ **metrics_report.json** with detailed statistics
✓ **Console output** showing:
  - Total files processed: 10
  - Total words: 1,210
  - Processing time: ~7-10 seconds
  - Node distribution chart

---

## 🎯 Next Steps

1. ✅ Run the lab (DONE)
2. 📖 Read **TOM_TAT_KET_QUA.txt** for results summary
3. 📚 Study **REFLECTION_ANSWERS.md** for deep learning
4. 🎓 Complete exercises in **LAB_GUIDE.md**
5. 🚀 Try with your own audio files

---


---
---

# 🚀 Hướng Dẫn Chạy - Lab Chuyển Đổi Giọng Nói Whisper.cpp

## Phiên Bản Tiếng Việt

### 📋 Yêu Cầu Hệ Thống

**Bắt buộc:**
- Python 3.7 trở lên
- Git (đã cài nếu bạn clone repo này)

**Tùy chọn (cho Whisper.cpp thật):**
- CMake hoặc Make
- Trình biên dịch C++ (GCC, Clang, hoặc MSVC)

### 🖥️ Hướng Dẫn Theo Hệ Điều Hành

---

## Windows

### Cách 1: Chạy Lab Hoàn Chỉnh (Khuyến Nghị)

Mở PowerShell và chạy:

```powershell
.\CHAY_FULL_LAB.ps1
```

### Cách 2: Chạy Từng Bước

```powershell
# Bước 1: Chuyển đổi âm thanh
python scripts/simulate_transcription.py

# Bước 2: Gộp kết quả
python scripts/concatenate_transcripts.py

# Bước 3: Phân tích metrics
python scripts/analyze_metrics.py
```

### Kết Quả Mong Đợi (Windows)

```
╔════════════════════════════════════════════════════════════╗
║     WHISPER.CPP DISTRIBUTED TRANSCRIPTION LAB              ║
║     Chạy Toàn Bộ Pipeline Tự Động                          ║
╚════════════════════════════════════════════════════════════╝

📍 BƯỚC 1: Chuyển đổi âm thanh thành văn bản
============================================================
🎙️  MÔ PHỎNG WHISPER TRANSCRIPTION
============================================================
Tổng số file: 10
Số node: 4
File mỗi node: ~2

📍 Node 1 - Xử lý 3 file:
[Node 1] Đang xử lý: jfk_1
[Node 1] ✓ Hoàn thành: jfk_1
[Node 1] Đang xử lý: jfk_10
[Node 1] ✓ Hoàn thành: jfk_10
...

============================================================
✅ HOÀN THÀNH!
============================================================
Đã xử lý: 10 file
Thời gian: 7.32 giây
Kết quả lưu tại: transcripts/
```

---

## macOS

### Cách 1: Chạy Lab Hoàn Chỉnh (Khuyến Nghị)

Mở Terminal và chạy:

```bash
# Cấp quyền thực thi cho scripts
chmod +x scripts/*.sh

# Chạy lab
python3 scripts/simulate_transcription.py
python3 scripts/concatenate_transcripts.py
python3 scripts/analyze_metrics.py
```

### Cách 2: Sử Dụng Bash Scripts

```bash
# Cấp quyền thực thi
chmod +x scripts/*.sh

# Chạy transcription
./scripts/parallel_transcribe.sh 4

# Gộp kết quả
./scripts/concatenate_transcripts.sh
```

### Kết Quả Mong Đợi (macOS)

```
============================================================
🎙️  MÔ PHỎNG WHISPER TRANSCRIPTION
============================================================
Tổng số file: 10
Số node: 4

📍 Node 1 - Xử lý 3 file:
[Node 1] Đang xử lý: jfk_1
[Node 1] ✓ Hoàn thành: jfk_1
[Node 1] Đang xử lý: jfk_10
[Node 1] ✓ Hoàn thành: jfk_10
[Node 1] Đang xử lý: jfk_2
[Node 1] ✓ Hoàn thành: jfk_2

📍 Node 2 - Xử lý 3 file:
[Node 2] Đang xử lý: jfk_3
[Node 2] ✓ Hoàn thành: jfk_3
...

✅ HOÀN THÀNH!
Đã xử lý: 10 file
Thời gian: 7.32 giây
```

---

## Linux (Ubuntu/Debian)

### Cách 1: Chạy Lab Hoàn Chỉnh (Khuyến Nghị)

```bash
# Cấp quyền thực thi cho scripts
chmod +x scripts/*.sh

# Chạy Python scripts
python3 scripts/simulate_transcription.py
python3 scripts/concatenate_transcripts.py
python3 scripts/analyze_metrics.py
```

### Cách 2: Sử Dụng Bash Scripts

```bash
# Cấp quyền thực thi
chmod +x scripts/*.sh

# Chạy transcription với 4 node
./scripts/parallel_transcribe.sh 4

# Gộp kết quả
./scripts/concatenate_transcripts.sh
```

### Kết Quả Mong Đợi (Linux)

```
============================================================
WHISPER TRANSCRIPTION METRICS REPORT
============================================================

Total Files Processed: 10
Total Words: 1210
Total Characters: 6220
Average Words per File: 121.00

============================================================
NODE DISTRIBUTION
============================================================
Node 1:
  Files Processed: 3
  Total Words: 363
  Avg Words/File: 121.00

Node 2:
  Files Processed: 3
  Total Words: 363
  Avg Words/File: 121.00

Node 3:
  Files Processed: 2
  Total Words: 242
  Avg Words/File: 121.00

Node 4:
  Files Processed: 2
  Total Words: 242
  Avg Words/File: 121.00

============================================================
WORD COUNT DISTRIBUTION (ASCII Chart)
============================================================
Node 1: ██████████████████████████████████████████████████ 363 words
Node 2: ██████████████████████████████████████████████████ 363 words
Node 3: █████████████████████████████████ 242 words
Node 4: █████████████████████████████████ 242 words
```

---

## 📊 File Kết Quả

Sau khi chạy lab, bạn sẽ thấy các file sau:

```
transcripts/
├── jfk_1_node1.txt          (121 từ)
├── jfk_2_node1.txt          (121 từ)
├── jfk_3_node2.txt          (121 từ)
├── jfk_4_node2.txt          (121 từ)
├── jfk_5_node2.txt          (121 từ)
├── jfk_6_node3.txt          (121 từ)
├── jfk_7_node3.txt          (121 từ)
├── jfk_8_node4.txt          (121 từ)
├── jfk_9_node4.txt          (121 từ)
├── jfk_10_node1.txt         (121 từ)
├── combined_transcript.txt  (1,378 từ - FILE TỔNG HỢP)
└── metrics_report.json      (Báo cáo chi tiết)
```

### Nội Dung Transcript Mẫu

```
And so, my fellow Americans, ask not what your country can do for you, 
ask what you can do for your country.

My fellow citizens of the world, ask not what America will do for you, 
but what together we can do for the freedom of man.

Finally, whether you are citizens of America or citizens of the world, 
ask of us here the same high standards of strength and sacrifice which 
we ask of you.

---
Processed by: Node 1
Source file: audio_samples\jfk_1.wav
Timestamp: 2025-11-07 13:55:33.233624
```

---

## 🔍 Xem Kết Quả

### Xem Transcript Tổng Hợp

**Windows:**
```powershell
Get-Content transcripts\combined_transcript.txt
```

**macOS/Linux:**
```bash
cat transcripts/combined_transcript.txt
```

### Xem Báo Cáo Metrics

**Windows:**
```powershell
Get-Content transcripts\metrics_report.json
```

**macOS/Linux:**
```bash
cat transcripts/metrics_report.json
```

### Xem Tóm Tắt

**Tất cả hệ điều hành:**
```bash
# Tiếng Việt
cat TOM_TAT_KET_QUA.txt

# Hướng dẫn bắt đầu
cat BAT_DAU_O_DAY.txt
```

---

## ⚙️ Tùy Chọn Nâng Cao

### Thay Đổi Số Lượng Node

**Windows:**
```powershell
# Mặc định: 4 nodes
# Để thay đổi, sửa file scripts/simulate_transcription.py
# Tìm dòng: num_nodes = 4
# Đổi thành: num_nodes = 8
```

**macOS/Linux:**
```bash
# Chạy với số node khác
./scripts/parallel_transcribe.sh 8  # Sử dụng 8 nodes
```

### Xử Lý Nhiều File Audio Hơn

1. Sao chép file `.wav` của bạn vào thư mục `audio_samples/`
2. Chạy lại lab
3. Tất cả file sẽ được xử lý tự động

**Ví dụ:**
```powershell
# Windows
Copy-Item "C:\my_audio\*.wav" audio_samples\

# macOS/Linux
cp ~/my_audio/*.wav audio_samples/
```

---

## 🐛 Xử Lý Lỗi

### Không Tìm Thấy Python

**Windows:**
```powershell
# Cài Python từ python.org
# Hoặc dùng Microsoft Store
# Sau đó chạy lại
```

**macOS:**
```bash
# Cài bằng Homebrew
brew install python3
```

**Linux:**
```bash
# Ubuntu/Debian
sudo apt-get update
sudo apt-get install python3

# Fedora/RHEL
sudo dnf install python3
```

### Lỗi Permission Denied (macOS/Linux)

```bash
# Cấp quyền thực thi
chmod +x scripts/*.sh
chmod +x scripts/*.py

# Chạy lại
python3 scripts/simulate_transcription.py
```

### Lỗi Execution Policy (Windows)

```powershell
# Chạy PowerShell với quyền Administrator
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser

# Sau đó chạy lại
.\CHAY_FULL_LAB.ps1
```

### Lỗi "Module not found"

```bash
# Cài các module cần thiết (nếu có)
pip install -r requirements.txt

# Hoặc cài riêng lẻ
pip install pathlib datetime
```

---

## 📚 Tài Liệu Tham Khảo

- **README.md** - Tổng quan dự án
- **QUICK_START.md** - Hướng dẫn bắt đầu nhanh
- **LAB_GUIDE.md** - Hướng dẫn chi tiết từng bước
- **REFLECTION_ANSWERS.md** - Câu trả lời chuyên sâu 5 câu hỏi
- **KET_QUA_LAB.md** - Báo cáo kết quả chi tiết
- **BAT_DAU_O_DAY.txt** - Bắt đầu từ đây (Tiếng Việt)
- **TOM_TAT_KET_QUA.txt** - Tóm tắt kết quả (Tiếng Việt)

---

## ✅ Dấu Hiệu Thành Công

Bạn biết lab chạy thành công khi thấy:

✓ **10 file transcript** được tạo trong thư mục `transcripts/`
✓ **combined_transcript.txt** chứa tất cả kết quả đã gộp
✓ **metrics_report.json** với thống kê chi tiết
✓ **Console hiển thị**:
  - Tổng file xử lý: 10
  - Tổng số từ: 1,210
  - Thời gian xử lý: ~7-10 giây
  - Biểu đồ phân bố node

### Ví Dụ Output Thành Công

```
╔════════════════════════════════════════════════════════════╗
║                    ✅ HOÀN THÀNH TẤT CẢ!                   ║
╚════════════════════════════════════════════════════════════╝

📂 Kết quả đã lưu tại:
   • transcripts/                  (10 file transcript riêng)
   • transcripts/combined_transcript.txt  (File tổng hợp)
   • transcripts/metrics_report.json      (Báo cáo JSON)
   • KET_QUA_LAB.md                       (Báo cáo chi tiết)

📈 Thống kê nhanh:
   • File đã xử lý: 10
   • Node sử dụng: 4
   • Tổng số từ: 1210
   • Trung bình: 121.0 từ/file

🎉 Chúc mừng! Bạn đã hoàn thành lab thành công!
```

---

## 🎯 Bước Tiếp Theo

1. ✅ Chạy lab (XONG)
2. 📖 Đọc **TOM_TAT_KET_QUA.txt** để xem tóm tắt kết quả
3. 📚 Học **REFLECTION_ANSWERS.md** để hiểu sâu hơn
4. 🎓 Làm bài tập trong **LAB_GUIDE.md**
5. 🚀 Thử với file audio của riêng bạn

---

## 💡 Mẹo Hữu Ích

### Xem File Đẹp Hơn

**Mở file .md bằng VS Code:**
```bash
code README.md
code REFLECTION_ANSWERS.md
```

**Xem JSON đẹp hơn:**
```bash
# Windows
Get-Content transcripts\metrics_report.json | ConvertFrom-Json | ConvertTo-Json

# macOS/Linux
cat transcripts/metrics_report.json | python3 -m json.tool
```

### So Sánh Kết Quả

```bash
# So sánh 2 transcript
diff transcripts/jfk_1_node1.txt transcripts/jfk_2_node1.txt
```

### Tìm Kiếm Trong Transcript

```bash
# Windows
Select-String -Path transcripts\*.txt -Pattern "Americans"

# macOS/Linux
grep -r "Americans" transcripts/
```

---

## 🌟 Tính Năng Nổi Bật

✨ **Đa nền tảng**: Chạy trên Windows, macOS, Linux
✨ **Tự động hóa**: 1 lệnh chạy toàn bộ
✨ **Song song**: Xử lý 4 node đồng thời
✨ **Nhanh chóng**: Hoàn thành trong ~10 giây
✨ **Chi tiết**: Báo cáo metrics đầy đủ
✨ **Học tập**: Tài liệu phong phú

---

## 📞 Hỗ Trợ

Nếu gặp vấn đề:

1. Kiểm tra phần **Xử Lý Lỗi** ở trên
2. Đọc **LAB_GUIDE.md** để biết chi tiết
3. Xem **BAT_DAU_O_DAY.txt** cho hướng dẫn cơ bản
4. Kiểm tra file log trong thư mục `transcripts/`

---

## 🎓 Khóa Học

**Course:** Open Source LLMOps Solutions (Coursera)  
**Lab:** Using Whisper.cpp for Distributed Transcription  
**Date:** November 7, 2025

---

🎉 **Chúc bạn thành công với lab!** 🎉

