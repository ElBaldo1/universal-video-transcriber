#!/bin/bash
# ==========================================================
#  transcribe.sh
#  Runs Whisper transcription for a selected lecture file
# ==========================================================

set -e
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$SCRIPT_DIR"

# Check venv
if [ ! -d "venv" ]; then
  echo "❌ Virtual environment not found. Please run ./setup.sh first."
  exit 1
fi

# Activate environment
source venv/bin/activate

# Ask for file input
read -p "Enter the name of the lecture file to transcribe (e.g., rasd_lecture.mp4): " FILE

if [ ! -f "$FILE" ]; then
  echo "❌ File not found: $FILE"
  deactivate
  exit 1
fi

# Output directory
mkdir -p transcripts

# Run Whisper
echo "🎧 Transcribing lecture..."
whisper "$FILE" --model small --language en --output_format txt --output_dir transcripts

echo "✅ Transcription completed."
echo "📄 Output file: transcripts/${FILE%.*}.txt"

deactivate
