# Whisper.cpp Distributed Transcription Lab

## Overview
This lab demonstrates parallel audio transcription using Whisper.cpp across simulated distributed nodes.

## Prerequisites
- Whisper.cpp compiled (main executable)
- Downloaded model: `ggml-tiny.en.bin`
- Audio samples in 16kHz 16-bit WAV format

## Lab Structure
```
.
├── whisper.cpp/          # Whisper.cpp repository
│   ├── main              # Main executable (Linux/Mac)
│   ├── main.exe          # Main executable (Windows)
│   ├── models/           # Model files
│   └── samples/          # Sample audio files
├── audio_samples/        # Multiple audio files for processing
├── transcripts/          # Output transcripts
└── scripts/              # Automation scripts
    ├── parallel_transcribe.sh
    ├── parallel_transcribe.ps1
    ├── concatenate_transcripts.sh
    ├── concatenate_transcripts.ps1
    └── analyze_metrics.py
```

## Lab Steps

### Step 1: Test Single Transcription
Test whisper.cpp with a single file:

**Linux/Mac:**
```bash
cd whisper.cpp
./main -m models/ggml-tiny.en.bin -f samples/jfk.wav
```

**Windows:**
```powershell
cd whisper.cpp
.\main.exe -m models\ggml-tiny.en.bin -f samples\jfk.wav
```

### Step 2: Prepare Audio Samples
Multiple copies of jfk.wav have been created in `audio_samples/` directory.

To create more samples:
```powershell
# PowerShell
for ($i=1; $i -le 20; $i++) { 
    Copy-Item "whisper.cpp\samples\jfk.wav" "audio_samples\jfk_$i.wav" 
}
```

```bash
# Bash
for i in {1..20}; do
    cp whisper.cpp/samples/jfk.wav audio_samples/jfk_$i.wav
done
```

### Step 3: Run Parallel Transcription

**PowerShell (Windows):**
```powershell
.\scripts\parallel_transcribe.ps1 -NumNodes 4
```

**Bash (Linux/Mac):**
```bash
chmod +x scripts/parallel_transcribe.sh
./scripts/parallel_transcribe.sh 4
```

This distributes audio files across 4 simulated nodes for parallel processing.

### Step 4: Validate Completions
Check that all transcripts were generated:

```powershell
# PowerShell
Get-ChildItem transcripts\*.txt | Measure-Object
```

```bash
# Bash
ls -l transcripts/*.txt | wc -l
```

### Step 5: Concatenate Transcripts

**PowerShell:**
```powershell
.\scripts\concatenate_transcripts.ps1
```

**Bash:**
```bash
chmod +x scripts/concatenate_transcripts.sh
./scripts/concatenate_transcripts.sh
```

### Step 6: Analyze Metrics

```bash
python scripts/analyze_metrics.py
```

This generates:
- Word count statistics
- Node distribution analysis
- Performance metrics
- JSON report for further analysis

## Reflection Questions

### 1. Hardware Considerations for Transcription Throughput

**Key Factors:**
- **CPU/GPU**: Whisper models can leverage GPU acceleration (CUDA, Metal, OpenCL)
- **Memory**: Larger models require more RAM (tiny: ~75MB, large: ~3GB)
- **Storage I/O**: Fast SSD improves file loading/saving
- **Network**: For distributed systems, bandwidth affects file transfer
- **Parallelization**: Multi-core CPUs enable concurrent processing

**Optimization Strategies:**
- Use quantized models (INT8) for faster inference
- Batch processing to maximize hardware utilization
- GPU acceleration for 2-3x speedup
- Memory-mapped file I/O for large datasets

### 2. Validating Transcription Accuracy

**Methods:**
- **Word Error Rate (WER)**: Compare against ground truth transcripts
- **Character Error Rate (CER)**: More granular accuracy metric
- **Human Review**: Sample-based quality checks
- **Confidence Scores**: Whisper provides per-token probabilities
- **Cross-validation**: Compare outputs from different models

**Tools:**
- `jiwer` Python library for WER calculation
- Manual annotation tools (Label Studio, Audacity)
- A/B testing with different model sizes

### 3. Alternatives to Bash for Distributed Jobs

**Options:**
- **Python**: `multiprocessing`, `concurrent.futures`, `Celery`
- **Workflow Engines**: Apache Airflow, Prefect, Luigi
- **Container Orchestration**: Kubernetes, Docker Swarm
- **HPC Schedulers**: SLURM, PBS, SGE
- **Cloud Services**: AWS Batch, Azure Batch, GCP Dataflow
- **Message Queues**: RabbitMQ, Redis Queue, Apache Kafka

**Example with Python:**
```python
from concurrent.futures import ProcessPoolExecutor

def transcribe(audio_file):
    # Transcription logic
    pass

with ProcessPoolExecutor(max_workers=4) as executor:
    results = executor.map(transcribe, audio_files)
```

### 4. Language Models and Domain Suitability

**Considerations:**
- **Training Data**: Models trained on specific domains perform better
- **Vocabulary**: Technical/medical terms may not be in general models
- **Accents & Dialects**: Regional variations affect accuracy
- **Language Support**: Multilingual vs. English-only models
- **Model Size**: Larger models (medium/large) handle complex domains better

**Domain-Specific Adaptations:**
- Fine-tune on domain-specific data
- Use custom vocabulary/spelling lists
- Post-processing with domain dictionaries
- Ensemble methods combining multiple models

### 5. Privacy Risks in Transcription

**Risks:**
- **Data Exposure**: Audio files may contain sensitive information
- **PII Leakage**: Names, addresses, phone numbers in transcripts
- **Unauthorized Access**: Transcripts stored insecurely
- **Third-party Services**: Cloud APIs may retain data
- **Metadata**: Timestamps, speakers, locations

**Mitigation Strategies:**
- **On-premise Processing**: Use local models (like whisper.cpp)
- **Encryption**: Encrypt audio files and transcripts at rest/transit
- **Access Controls**: Role-based permissions, audit logs
- **Data Minimization**: Delete audio after transcription
- **Anonymization**: Redact PII from transcripts
- **Compliance**: GDPR, HIPAA, SOC2 requirements

## Challenge Explorations

### 1. Profile Models and Tune Pipelines

Compare different Whisper models:

```bash
# Test different models
for model in tiny.en base.en small.en medium.en; do
    echo "Testing $model"
    time ./main -m models/ggml-$model.bin -f samples/jfk.wav
done
```

Metrics to track:
- Inference time
- Memory usage
- Accuracy (WER)
- Model size

### 2. Handle Transmission Errors

Implement retry logic and error handling:

```python
import time
from functools import wraps

def retry_on_failure(max_retries=3, delay=1):
    def decorator(func):
        @wraps(func)
        def wrapper(*args, **kwargs):
            for attempt in range(max_retries):
                try:
                    return func(*args, **kwargs)
                except Exception as e:
                    if attempt == max_retries - 1:
                        raise
                    time.sleep(delay * (2 ** attempt))
            return None
        return wrapper
    return decorator

@retry_on_failure(max_retries=3)
def transcribe_with_retry(audio_file):
    # Transcription logic
    pass
```

### 3. Structured JSON Output

Modify transcription to output JSON with timestamps:

```bash
./main -m models/ggml-tiny.en.bin -f samples/jfk.wav -oj
```

Example JSON structure:
```json
{
  "segments": [
    {
      "start": 0.0,
      "end": 2.5,
      "text": "And so my fellow Americans",
      "speaker": "Speaker_1"
    }
  ]
}
```

### 4. Domain-Specific Vocabulary Filtering

Post-process transcripts with custom vocabulary:

```python
import re

def apply_domain_vocabulary(transcript, vocabulary_map):
    """Replace generic terms with domain-specific ones"""
    for generic, specific in vocabulary_map.items():
        transcript = re.sub(
            r'\b' + re.escape(generic) + r'\b',
            specific,
            transcript,
            flags=re.IGNORECASE
        )
    return transcript

# Example: Medical domain
medical_vocab = {
    'heart attack': 'myocardial infarction',
    'high blood pressure': 'hypertension'
}
```

### 5. Blockchain-Enabled Access Controls

Implement immutable audit trail:

```python
import hashlib
import json
from datetime import datetime

class TranscriptBlockchain:
    def __init__(self):
        self.chain = []
        
    def add_access_record(self, user, transcript_id, action):
        record = {
            'timestamp': datetime.now().isoformat(),
            'user': user,
            'transcript_id': transcript_id,
            'action': action,
            'previous_hash': self.get_last_hash()
        }
        record['hash'] = self.calculate_hash(record)
        self.chain.append(record)
        
    def calculate_hash(self, record):
        record_string = json.dumps(record, sort_keys=True)
        return hashlib.sha256(record_string.encode()).hexdigest()
        
    def get_last_hash(self):
        return self.chain[-1]['hash'] if self.chain else '0'
```

## Additional Resources

- [Whisper.cpp GitHub](https://github.com/ggerganov/whisper.cpp)
- [OpenAI Whisper Paper](https://arxiv.org/abs/2212.04356)
- [Distributed Computing Patterns](https://www.patterns.dev/)
- [Audio Processing Best Practices](https://wiki.audacityteam.org/)

## Troubleshooting

**Issue**: Model not found
- **Solution**: Run `./models/download-ggml-model.sh tiny.en`

**Issue**: Slow transcription
- **Solution**: Use smaller model or enable GPU acceleration

**Issue**: Out of memory
- **Solution**: Process files sequentially or use smaller batches

**Issue**: Permission denied on scripts
- **Solution**: `chmod +x scripts/*.sh`
