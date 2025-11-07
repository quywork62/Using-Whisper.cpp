# Quick Start Guide

## Current Setup Status

✓ Whisper.cpp repository cloned
✓ Model downloaded (ggml-tiny.en.bin)
✓ 10 audio sample files created
✓ Scripts prepared for parallel processing

## Next Steps

### Option 1: Build Whisper.cpp (Recommended)

If you have build tools installed:

**Windows with Visual Studio:**
```powershell
cd whisper.cpp
cmake -B build
cmake --build build --config Release
```

**Windows with MinGW/MSYS2:**
```bash
cd whisper.cpp
make
```

**Linux/Mac:**
```bash
cd whisper.cpp
make
```

### Option 2: Use Pre-built Binaries

Download pre-built binaries from the Whisper.cpp releases page:
https://github.com/ggerganov/whisper.cpp/releases

### Option 3: Use Docker

```bash
docker run -it -v ${PWD}:/workspace whisper-cpp:latest
```

## Running the Lab

### 1. Test Single Transcription

```powershell
# Windows
.\scripts\test_single_transcription.ps1

# Linux/Mac
chmod +x scripts/*.sh
./scripts/test_single_transcription.sh
```

### 2. Run Parallel Transcription

```powershell
# Windows - Process 10 files across 4 nodes
.\scripts\parallel_transcribe.ps1 -NumNodes 4

# Linux/Mac
./scripts/parallel_transcribe.sh 4
```

### 3. Concatenate Results

```powershell
# Windows
.\scripts\concatenate_transcripts.ps1

# Linux/Mac
./scripts/concatenate_transcripts.sh
```

### 4. Analyze Metrics

```bash
python scripts/analyze_metrics.py
```

## Expected Output

After running the parallel transcription, you should see:

```
transcripts/
├── jfk_1_node1.txt
├── jfk_2_node1.txt
├── jfk_3_node2.txt
├── jfk_4_node2.txt
├── jfk_5_node3.txt
├── jfk_6_node3.txt
├── jfk_7_node4.txt
├── jfk_8_node4.txt
├── jfk_9_node4.txt
├── jfk_10_node4.txt
├── combined_transcript.txt
└── metrics_report.json
```

## Troubleshooting

### "main.exe not found"
- Build whisper.cpp first (see Option 1 above)
- Or download pre-built binary (see Option 2)

### "Model not found"
```powershell
cd whisper.cpp\models
.\download-ggml-model.cmd tiny.en
```

### "Permission denied" (Linux/Mac)
```bash
chmod +x scripts/*.sh
chmod +x whisper.cpp/main
```

### Slow performance
- Use smaller model (tiny instead of base/small)
- Reduce number of parallel nodes
- Enable GPU acceleration if available

## Lab Documentation

- **LAB_GUIDE.md**: Complete lab instructions and exercises
- **REFLECTION_ANSWERS.md**: Detailed answers to all reflection questions
- **This file**: Quick start instructions

## Learning Objectives Covered

✓ Audio transcription with Whisper.cpp
✓ Distributed job coordination
✓ Parallel processing patterns
✓ Performance metrics and analysis
✓ Privacy and security considerations
✓ Domain-specific model adaptation

## Additional Challenges

Once you complete the basic lab, try:

1. **Model Comparison**: Test different model sizes (tiny, base, small)
2. **Error Handling**: Add retry logic for failed transcriptions
3. **JSON Output**: Generate structured JSON with timestamps
4. **Real-time Processing**: Stream audio for live transcription
5. **Speaker Diarization**: Identify different speakers
6. **Custom Vocabulary**: Add domain-specific terms

## Resources

- [Whisper.cpp Documentation](https://github.com/ggerganov/whisper.cpp)
- [OpenAI Whisper Paper](https://arxiv.org/abs/2212.04356)
- [Lab Guide](LAB_GUIDE.md)
- [Reflection Answers](REFLECTION_ANSWERS.md)

## Support

If you encounter issues:
1. Check the Troubleshooting section above
2. Review the LAB_GUIDE.md for detailed instructions
3. Check Whisper.cpp GitHub issues
4. Verify your system meets the requirements

Happy transcribing! 🎙️
