#!/bin/bash
# Concatenate all transcripts into a single file

OUTPUT_DIR="transcripts"
FINAL_OUTPUT="transcripts/combined_transcript.txt"

echo "=== Concatenating Transcripts ==="

# Create header
cat > "$FINAL_OUTPUT" << EOF
Combined Whisper Transcription Results
Generated: $(date)
=====================================

EOF

# Concatenate all transcript files
for transcript in "$OUTPUT_DIR"/*.txt; do
    if [ "$transcript" != "$FINAL_OUTPUT" ]; then
        filename=$(basename "$transcript")
        echo "" >> "$FINAL_OUTPUT"
        echo "=== $filename ===" >> "$FINAL_OUTPUT"
        cat "$transcript" >> "$FINAL_OUTPUT"
        echo "" >> "$FINAL_OUTPUT"
    fi
done

echo "Combined transcript saved to: $FINAL_OUTPUT"
echo ""
echo "=== Transcript Statistics ==="
echo "Total files processed: $(ls -1 "$OUTPUT_DIR"/*.txt | grep -v combined | wc -l)"
echo "Total words: $(cat "$FINAL_OUTPUT" | wc -w)"
echo "Total lines: $(cat "$FINAL_OUTPUT" | wc -l)"
