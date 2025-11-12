#!/bin/bash
# ==========================================================
#  transcribe.sh
#  Universal Whisper transcription launcher (macOS / Linux)
# ==========================================================

set -e
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$SCRIPT_DIR"

# 1. Check for virtual environment
if [ ! -d "venv" ]; then
  echo "❌ Virtual environment not found. Please run ./setup.sh first."
  exit 1
fi

# 2. Activate venv
source venv/bin/activate

# 3. Check for ffmpeg
if ! command -v ffmpeg &> /dev/null; then
  echo "❌ ffmpeg not found."
  echo "Please install it with 'brew install ffmpeg' (macOS) or 'sudo apt install ffmpeg' (Linux)."
  deactivate
  exit 1
fi

# 4. Ask for the file to transcribe
read -p "Enter the name of the audio/video file to transcribe (e.g., lecture_admin_law.mp4): " FILE

if [ ! -f "$FILE" ]; then
  echo "❌ File not found: $FILE"
  deactivate
  exit 1
fi

# 5. Create transcripts directory
mkdir -p transcripts

# 6. Run Whisper
echo "🎧 Transcribing $FILE ..."
whisper "$FILE" \
  --model small \
  --language en \
  --output_format txt \
  --output_dir transcripts

echo "✅ Transcription completed."
echo "📄 Output file: transcripts/${FILE%.*}.txt"

# 7. Deactivate venv
deactivate
