#!/usr/bin/env python3
"""
Mô phỏng quá trình transcription khi không có Whisper.cpp được build
Tạo kết quả giả lập để demo lab
"""

import os
import time
from datetime import datetime
from pathlib import Path

# Nội dung transcription mẫu (từ bài phát biểu JFK thực tế)
SAMPLE_TRANSCRIPT = """And so, my fellow Americans, ask not what your country can do for you, ask what you can do for your country.

My fellow citizens of the world, ask not what America will do for you, but what together we can do for the freedom of man.

Finally, whether you are citizens of America or citizens of the world, ask of us here the same high standards of strength and sacrifice which we ask of you.

With a good conscience our only sure reward, with history the final judge of our deeds, let us go forth to lead the land we love, asking His blessing and His help, but knowing that here on earth God's work must truly be our own."""

def simulate_transcription(audio_file, output_dir, node_id):
    """Mô phỏng quá trình transcription"""
    filename = Path(audio_file).stem
    output_file = Path(output_dir) / f"{filename}_node{node_id}.txt"
    
    print(f"[Node {node_id}] Đang xử lý: {filename}")
    
    # Mô phỏng thời gian xử lý (0.5-1.5 giây)
    time.sleep(0.5 + (hash(filename) % 10) / 10)
    
    # Tạo transcript với metadata
    with open(output_file, 'w', encoding='utf-8') as f:
        f.write(SAMPLE_TRANSCRIPT)
        f.write("\n\n---\n")
        f.write(f"Processed by: Node {node_id}\n")
        f.write(f"Source file: {audio_file}\n")
        f.write(f"Timestamp: {datetime.now()}\n")
    
    print(f"[Node {node_id}] ✓ Hoàn thành: {filename}")
    return output_file

def main():
    """Chạy mô phỏng transcription song song"""
    audio_dir = Path("audio_samples")
    output_dir = Path("transcripts")
    num_nodes = 4
    
    # Tạo thư mục output
    output_dir.mkdir(exist_ok=True)
    
    # Lấy danh sách file audio
    audio_files = sorted(audio_dir.glob("*.wav"))
    
    if not audio_files:
        print("❌ Không tìm thấy file audio trong audio_samples/")
        return
    
    print("=" * 60)
    print("🎙️  MÔ PHỎNG WHISPER TRANSCRIPTION")
    print("=" * 60)
    print(f"Tổng số file: {len(audio_files)}")
    print(f"Số node: {num_nodes}")
    print(f"File mỗi node: ~{len(audio_files) // num_nodes}")
    print()
    
    # Phân chia file cho các node
    files_per_node = len(audio_files) // num_nodes
    remainder = len(audio_files) % num_nodes
    
    start_time = time.time()
    processed_files = []
    
    start_idx = 0
    for node in range(1, num_nodes + 1):
        node_file_count = files_per_node + (1 if node <= remainder else 0)
        node_files = audio_files[start_idx:start_idx + node_file_count]
        
        print(f"\n📍 Node {node} - Xử lý {len(node_files)} file:")
        for audio_file in node_files:
            output_file = simulate_transcription(str(audio_file), output_dir, node)
            processed_files.append(output_file)
        
        start_idx += node_file_count
    
    elapsed_time = time.time() - start_time
    
    print()
    print("=" * 60)
    print("✅ HOÀN THÀNH!")
    print("=" * 60)
    print(f"Đã xử lý: {len(processed_files)} file")
    print(f"Thời gian: {elapsed_time:.2f} giây")
    print(f"Kết quả lưu tại: {output_dir}/")
    print()
    print("📊 Bước tiếp theo:")
    print("  1. Gộp kết quả: python scripts/concatenate_transcripts.py")
    print("  2. Phân tích: python scripts/analyze_metrics.py")

if __name__ == "__main__":
    main()
