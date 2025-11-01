#!/bin/bash
# Universal Whisper transcription launcher
# Works on macOS and Linux
# Prompts for input file and automatically activates the local venv

# Get the directory where this script is located
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

# Check if the virtual environment exists
if [ ! -d "$SCRIPT_DIR/venv" ]; then
  echo "❌ Virtual environment not found at $SCRIPT_DIR/venv"
  echo "Please create one with: python3 -m venv venv && source venv/bin/activate && pip install openai-whisper"
  exit 1
fi

# Activate the virtual environment
source "$SCRIPT_DIR/venv/bin/activate"

# Ask for the file to transcribe
read -p "Enter the name of the audio/video file to transcribe (e.g., rasd.mp4): " FILE

# Check if the file exists
if [ ! -f "$SCRIPT_DIR/$FILE" ]; then
  echo "❌ File not found: $FILE"
  deactivate
  exit 1
fi

# Run Whisper
echo "🎧 Transcribing $FILE ..."
whisper "$SCRIPT_DIR/$FILE" --model small --language en --output_format txt

echo "✅ Transcription completed."
echo "📄 Output file: ${FILE%.*}.txt"

# Deactivate the virtual environment
deactivate
