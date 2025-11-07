#!/bin/bash
# Parallel Whisper Transcription Script
# Distributes audio files across multiple nodes for parallel processing

# Configuration
MODEL_PATH="models/ggml-tiny.en.bin"
AUDIO_DIR="audio_samples"
OUTPUT_DIR="transcripts"
NUM_NODES=${1:-4}  # Default to 4 nodes if not specified

# Create output directory if it doesn't exist
mkdir -p "$OUTPUT_DIR"

# Get list of audio files
audio_files=("$AUDIO_DIR"/*.wav)
total_files=${#audio_files[@]}

echo "=== Whisper.cpp Parallel Transcription ==="
echo "Total audio files: $total_files"
echo "Number of nodes: $NUM_NODES"
echo "Files per node: $((total_files / NUM_NODES))"
echo ""

# Function to process a batch of files on a node
process_node() {
    local node_id=$1
    shift
    local files=("$@")
    
    echo "[Node $node_id] Starting transcription of ${#files[@]} files..."
    
    for audio_file in "${files[@]}"; do
        filename=$(basename "$audio_file" .wav)
        output_file="$OUTPUT_DIR/${filename}_node${node_id}.txt"
        
        echo "[Node $node_id] Processing: $filename"
        
        # Run whisper transcription
        ./main -m "$MODEL_PATH" -f "$audio_file" -otxt -of "$OUTPUT_DIR/${filename}_node${node_id}" 2>&1 | \
            grep -E "(processing|error)" || true
        
        # Add metadata
        echo "" >> "$output_file"
        echo "---" >> "$output_file"
        echo "Processed by: Node $node_id" >> "$output_file"
        echo "Source file: $audio_file" >> "$output_file"
        echo "Timestamp: $(date)" >> "$output_file"
    done
    
    echo "[Node $node_id] Completed!"
}

# Split files across nodes
files_per_node=$((total_files / NUM_NODES))
remainder=$((total_files % NUM_NODES))

start_idx=0
for ((node=1; node<=NUM_NODES; node++)); do
    # Calculate how many files this node should process
    node_file_count=$files_per_node
    if [ $node -le $remainder ]; then
        ((node_file_count++))
    fi
    
    # Extract files for this node
    node_files=("${audio_files[@]:$start_idx:$node_file_count}")
    
    # Process in background (simulating distributed nodes)
    process_node $node "${node_files[@]}" &
    
    start_idx=$((start_idx + node_file_count))
done

# Wait for all background jobs to complete
echo ""
echo "Waiting for all nodes to complete..."
wait

echo ""
echo "=== Transcription Complete ==="
echo "Output files saved to: $OUTPUT_DIR"
