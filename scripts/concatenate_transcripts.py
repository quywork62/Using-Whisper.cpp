#!/usr/bin/env python3
"""
Gộp tất cả các file transcript thành một file duy nhất
"""

from pathlib import Path
from datetime import datetime

def concatenate_transcripts(output_dir='transcripts'):
    """Gộp tất cả transcript files"""
    transcript_path = Path(output_dir)
    
    if not transcript_path.exists():
        print(f"❌ Không tìm thấy thư mục: {output_dir}")
        return
    
    final_output = transcript_path / 'combined_transcript.txt'
    
    print("=" * 60)
    print("📝 GỘP CÁC FILE TRANSCRIPT")
    print("=" * 60)
    
    # Tạo header
    with open(final_output, 'w', encoding='utf-8') as outfile:
        outfile.write("Combined Whisper Transcription Results\n")
        outfile.write(f"Generated: {datetime.now()}\n")
        outfile.write("=" * 60 + "\n\n")
        
        # Lấy tất cả file transcript (trừ file combined)
        transcripts = sorted([f for f in transcript_path.glob('*.txt') 
                            if f.name != 'combined_transcript.txt'])
        
        if not transcripts:
            print("❌ Không tìm thấy file transcript nào!")
            return
        
        print(f"Đang gộp {len(transcripts)} file...\n")
        
        # Gộp từng file
        for transcript in transcripts:
            print(f"  ✓ {transcript.name}")
            outfile.write(f"\n{'=' * 60}\n")
            outfile.write(f"=== {transcript.name} ===\n")
            outfile.write(f"{'=' * 60}\n\n")
            
            with open(transcript, 'r', encoding='utf-8') as infile:
                outfile.write(infile.read())
            
            outfile.write("\n")
    
    # Thống kê
    with open(final_output, 'r', encoding='utf-8') as f:
        content = f.read()
        word_count = len(content.split())
        line_count = len(content.split('\n'))
    
    print()
    print("=" * 60)
    print("✅ HOÀN THÀNH!")
    print("=" * 60)
    print(f"File đã gộp: {final_output}")
    print(f"Tổng số file: {len(transcripts)}")
    print(f"Tổng số từ: {word_count:,}")
    print(f"Tổng số dòng: {line_count:,}")

if __name__ == '__main__':
    concatenate_transcripts()
