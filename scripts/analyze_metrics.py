#!/usr/bin/env python3
"""
Analyze transcription metrics and generate charts
"""

import os
import re
from pathlib import Path
from collections import defaultdict
import json

def analyze_transcript(filepath):
    """Extract metrics from a single transcript file"""
    with open(filepath, 'r', encoding='utf-8') as f:
        content = f.read()
    
    # Extract metadata
    node_match = re.search(r'Processed by: Node (\d+)', content)
    timestamp_match = re.search(r'Timestamp: (.+)', content)
    
    # Remove metadata section for word count
    text_content = re.split(r'---', content)[0]
    
    words = text_content.split()
    word_count = len(words)
    
    return {
        'filename': filepath.name,
        'node': int(node_match.group(1)) if node_match else None,
        'timestamp': timestamp_match.group(1) if timestamp_match else None,
        'word_count': word_count,
        'char_count': len(text_content),
        'line_count': len(text_content.split('\n'))
    }

def generate_metrics_report(transcript_dir='transcripts'):
    """Generate comprehensive metrics report"""
    transcript_path = Path(transcript_dir)
    
    if not transcript_path.exists():
        print(f"Error: Directory {transcript_dir} not found")
        return
    
    # Analyze all transcripts
    metrics = []
    node_stats = defaultdict(lambda: {'files': 0, 'words': 0})
    
    for transcript_file in transcript_path.glob('*.txt'):
        if transcript_file.name == 'combined_transcript.txt':
            continue
            
        metric = analyze_transcript(transcript_file)
        metrics.append(metric)
        
        if metric['node']:
            node_stats[metric['node']]['files'] += 1
            node_stats[metric['node']]['words'] += metric['word_count']
    
    # Generate report
    print("=" * 60)
    print("WHISPER TRANSCRIPTION METRICS REPORT")
    print("=" * 60)
    print()
    
    print(f"Total Files Processed: {len(metrics)}")
    print(f"Total Words: {sum(m['word_count'] for m in metrics)}")
    print(f"Total Characters: {sum(m['char_count'] for m in metrics)}")
    print(f"Average Words per File: {sum(m['word_count'] for m in metrics) / len(metrics):.2f}")
    print()
    
    print("=" * 60)
    print("NODE DISTRIBUTION")
    print("=" * 60)
    for node_id in sorted(node_stats.keys()):
        stats = node_stats[node_id]
        print(f"Node {node_id}:")
        print(f"  Files Processed: {stats['files']}")
        print(f"  Total Words: {stats['words']}")
        print(f"  Avg Words/File: {stats['words'] / stats['files']:.2f}")
        print()
    
    print("=" * 60)
    print("INDIVIDUAL FILE METRICS")
    print("=" * 60)
    for metric in sorted(metrics, key=lambda x: x['word_count'], reverse=True):
        print(f"{metric['filename']:<30} | Node {metric['node']} | {metric['word_count']:>5} words")
    
    # Save JSON report
    report_file = transcript_path / 'metrics_report.json'
    with open(report_file, 'w') as f:
        json.dump({
            'summary': {
                'total_files': len(metrics),
                'total_words': sum(m['word_count'] for m in metrics),
                'total_chars': sum(m['char_count'] for m in metrics),
                'avg_words_per_file': sum(m['word_count'] for m in metrics) / len(metrics)
            },
            'node_stats': dict(node_stats),
            'file_metrics': metrics
        }, f, indent=2)
    
    print()
    print(f"Detailed metrics saved to: {report_file}")
    
    # Generate simple ASCII chart
    print()
    print("=" * 60)
    print("WORD COUNT DISTRIBUTION (ASCII Chart)")
    print("=" * 60)
    
    max_words = max(node_stats[n]['words'] for n in node_stats)
    scale = 50 / max_words if max_words > 0 else 1
    
    for node_id in sorted(node_stats.keys()):
        words = node_stats[node_id]['words']
        bar_length = int(words * scale)
        bar = '█' * bar_length
        print(f"Node {node_id}: {bar} {words} words")

if __name__ == '__main__':
    generate_metrics_report()
