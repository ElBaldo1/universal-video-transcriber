#!/bin/bash
# ==========================================================
#  setup.sh
#  Initializes environment for Whisper Lecture Transcriber
# ==========================================================

set -e
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$SCRIPT_DIR"

echo "📦 Setting up Whisper Lecture Transcriber..."

# 1. Check Python
if ! command -v python3 &> /dev/null; then
  echo "❌ Python3 not found. Please install Python 3.9+ first."
  exit 1
fi

# 2. Create venv if missing
if [ ! -d "venv" ]; then
  echo "Creating virtual environment..."
  python3 -m venv venv
else
  echo "Virtual environment already exists."
fi

# 3. Activate venv
source venv/bin/activate

# 4. Upgrade pip and install deps
echo "Installing dependencies..."
pip install --upgrade pip
pip install -r requirements.txt

# 5. Confirmation
echo "✅ Setup completed successfully."
echo "You can now run: ./transcribe.sh"

deactivate
