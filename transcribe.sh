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
  echo "Virtual environment not found. Please run ./setup.sh first."
  exit 1
fi

# 2. Activate venv
source venv/bin/activate

# 3. Check for ffmpeg
if ! command -v ffmpeg &> /dev/null; then
  echo "ffmpeg not found."
  echo "Please install it with 'brew install ffmpeg' (macOS) or 'sudo apt install ffmpeg' (Linux)."
  deactivate
  exit 1
fi

# 4. Ask for the file to transcribe
read -p "Enter the name of the audio/video file to transcribe (e.g., lecture_admin_law.mp4): " FILE

if [ ! -f "$FILE" ]; then
  echo "File not found: $FILE"
  deactivate
  exit 1
fi

# 5. Ask for the language of the file
echo "-------------------------------"
echo "Select the language of the file:"
echo "EN = English"
echo "IT = Italian"
echo "FR = French"
echo "DE = German"
echo "ES = Spanish"
read -p "Enter language code (e.g., EN): " LANG_CODE

# Normalize to uppercase
LANG_CODE=$(echo "$LANG_CODE" | tr '[:lower:]' '[:upper:]')

# Map language code to Whisper language tag
case "$LANG_CODE" in
  EN) WHISPER_LANG="en" ;;
  IT) WHISPER_LANG="it" ;;
  FR) WHISPER_LANG="fr" ;;
  DE) WHISPER_LANG="de" ;;
  ES) WHISPER_LANG="es" ;;
  *)
    echo "Unsupported language code: $LANG_CODE"
    echo "Supported languages: EN, IT, FR, DE, ES"
    deactivate
    exit 1
    ;;
esac

# 6. Create transcripts directory
mkdir -p transcripts

# 7. Run Whisper
echo "Transcribing $FILE using language: $WHISPER_LANG ..."
whisper "$FILE" \
  --model small \
  --language "$WHISPER_LANG" \
  --output_format txt \
  --output_dir transcripts

echo "Transcription completed."
echo "Output file: transcripts/${FILE%.*}.txt"

# 8. Deactivate venv
deactivate
