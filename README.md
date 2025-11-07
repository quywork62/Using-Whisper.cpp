# Whisper.cpp Distributed Transcription Lab

Complete lab environment for learning distributed audio transcription using Whisper.cpp.

## 📁 Project Structure

```
.
├── whisper.cpp/              # Whisper.cpp repository
│   ├── models/               # AI models
│   │   └── ggml-tiny.en.bin # Downloaded model
│   └── samples/              # Sample audio files
│       └── jfk.wav          # JFK speech sample
│
├── audio_samples/            # Multiple audio files for parallel processing
│   ├── jfk_1.wav
│   ├── jfk_2.wav
│   └── ... (10 files total)
│
├── transcripts/              # Output directory (created after running)
│   ├── jfk_1_node1.txt
│   ├── combined_transcript.txt
│   └── metrics_report.json
│
├── scripts/                  # Automation scripts
│   ├── parallel_transcribe.sh         # Bash parallel processing
│   ├── parallel_transcribe.ps1        # PowerShell parallel processing
│   ├── concatenate_transcripts.sh     # Bash concatenation
│   ├── concatenate_transcripts.ps1    # PowerShell concatenation
│   ├── analyze_metrics.py             # Python metrics analysis
│   ├── test_single_transcription.ps1  # Setup verification
│   └── build_whisper.ps1              # Build helper
│
└── Documentation/
    ├── README.md                      # This file
    ├── QUICK_START.md                 # Quick start guide
    ├── LAB_GUIDE.md                   # Complete lab instructions
    └── REFLECTION_ANSWERS.md          # Detailed reflection answers
```

## 🚀 Quick Start

### 1. Build Whisper.cpp

```powershell
# Windows
.\scripts\build_whisper.ps1

# Linux/Mac
cd whisper.cpp && make
```

### 2. Test Setup

```powershell
.\scripts\test_single_transcription.ps1
```

### 3. Run Parallel Transcription

```powershell
# Windows
.\scripts\parallel_transcribe.ps1 -NumNodes 4

# Linux/Mac
./scripts/parallel_transcribe.sh 4
```

### 4. Analyze Results

```bash
python scripts/analyze_metrics.py
```

## 📚 Documentation

- **[QUICK_START.md](QUICK_START.md)** - Get started in 5 minutes
- **[LAB_GUIDE.md](LAB_GUIDE.md)** - Complete lab instructions with exercises
- **[REFLECTION_ANSWERS.md](REFLECTION_ANSWERS.md)** - In-depth answers to reflection questions

## 🎯 Learning Objectives

This lab covers:

1. **Audio Transcription**: Using Whisper.cpp for speech-to-text
2. **Distributed Processing**: Splitting workloads across multiple nodes
3. **Parallel Computing**: Concurrent job execution patterns
4. **Performance Analysis**: Metrics collection and visualization
5. **Privacy & Security**: Best practices for sensitive data
6. **Domain Adaptation**: Customizing models for specific use cases

## 🔍 Lab Steps Overview

1. ✅ Test single transcription
2. ✅ Prepare audio samples (10 files created)
3. ⏳ Run parallel transcription across nodes
4. ⏳ Validate all completions
5. ⏳ Concatenate output transcripts
6. ⏳ Analyze metrics and generate charts

## 💡 Reflection Questions Covered

1. **Hardware Considerations**: CPU, GPU, memory, storage impact on throughput
2. **Accuracy Validation**: WER, CER, confidence scores, human review
3. **Distributed Coordination**: Alternatives to Bash (Python, Kubernetes, Airflow)
4. **Domain Suitability**: Model selection for medical, legal, technical domains
5. **Privacy Risks**: PII exposure, encryption, compliance (GDPR, HIPAA)

## 🚧 Challenge Explorations

- Profile various models (tiny, base, small, medium, large)
- Implement error handling and retry logic
- Generate structured JSON output with timestamps
- Apply domain-specific vocabulary filtering
- Implement blockchain-based access controls

## 🛠️ Requirements

### Software
- Whisper.cpp (included)
- C++ compiler (GCC, Clang, or MSVC)
- CMake or Make
- Python 3.7+ (for metrics analysis)

### Hardware
- CPU: Multi-core recommended
- RAM: 2GB minimum (4GB+ recommended)
- Storage: 1GB free space
- GPU: Optional (CUDA/Metal for acceleration)

## 📊 Expected Results

After completing the lab:

- 10 transcribed text files
- Combined transcript with all results
- JSON metrics report
- Performance statistics
- Word count distribution charts

## 🔧 Troubleshooting

### Build Issues
```powershell
# Try the build helper script
.\scripts\build_whisper.ps1
```

### Model Not Found
```powershell
cd whisper.cpp\models
.\download-ggml-model.cmd tiny.en
```

### Permission Errors (Linux/Mac)
```bash
chmod +x scripts/*.sh
chmod +x whisper.cpp/main
```

## 📖 Additional Resources

- [Whisper.cpp GitHub](https://github.com/ggerganov/whisper.cpp)
- [OpenAI Whisper Paper](https://arxiv.org/abs/2212.04356)
- [Coursera Lab Link](https://www.coursera.org/learn/open-source-llmops-solutions/ungradedLab/DBsOs/using-whisper-cpp)

## 🎓 Course Context

This lab is part of the **Open Source LLMOps Solutions** course on Coursera, focusing on practical implementation of distributed transcription systems.

## ✨ Features

- ✅ Cross-platform support (Windows, Linux, Mac)
- ✅ Parallel processing simulation
- ✅ Comprehensive metrics analysis
- ✅ Privacy-focused design
- ✅ Production-ready patterns
- ✅ Extensive documentation

## 🤝 Contributing

This is a learning lab. Feel free to:
- Experiment with different models
- Modify scripts for your use case
- Add new analysis features
- Share improvements

## 📝 License

This lab uses Whisper.cpp which is licensed under the MIT License.

## 🎯 Next Steps

1. Complete the basic lab exercises
2. Answer reflection questions
3. Attempt challenge explorations
4. Apply learnings to real-world projects

---

**Ready to start?** Check out [QUICK_START.md](QUICK_START.md) for immediate next steps!
