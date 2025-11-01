# 🎓 Whisper Lecture Transcriber

A lightweight, fully local tool to **transcribe university lectures** (audio or video) into clean text using [OpenAI Whisper](https://github.com/openai/whisper).

The workflow is automated:
- Creates a virtual environment
- Installs all dependencies
- Transcribes any lecture file you choose
- Saves the transcript in a `transcripts/` folder

---

## ⚙️ 1. Setup Environment

Run this command once to prepare everything:

```bash
bash setup.sh
```

It will:
- Create a Python virtual environment (`venv/`)
- Install `openai-whisper`, `torch`, and `torchaudio`
- Verify that Python is available

---

## 🎧 2. Transcribe a Lecture

After setup, run the transcription script:

```bash
bash transcribe.sh
```

When prompted, enter your file name (including extension):

```
Enter the name of the lecture file to transcribe (e.g., rasd_lecture.mp4): critical_rasd_lab_review.mp4
```

Whisper will process the audio/video and generate a text file:

```
transcripts/critical_rasd_lab_review.txt
```

---

## 🗂 Project Structure

```
lecture-transcriber/
├── setup.sh           # Creates venv and installs dependencies
├── transcribe.sh      # Runs Whisper transcription
├── requirements.txt   # Required Python packages
├── transcripts/       # Auto-created for transcripts
├── .gitignore
└── README.md
```

---

## 💡 Notes

- Works on **macOS** and **Linux** (Windows users can run via WSL).
- Supported input formats: `.mp4`, `.mp3`, `.m4a`, `.wav`, `.ogg`, etc.
- Default model: `small` (fast, accurate for English).
- To increase accuracy, edit `transcribe.sh` and replace:
  ```bash
  --model small
  ```
  with:
  ```bash
  --model medium
  ```
- Requires **Python 3.9+**.

---

## 🔍 Troubleshooting

**Q:** “File not found” error  
➡ Ensure the file is in the same folder as `transcribe.sh` and use the full name with extension.

**Q:** “Virtual environment not found”  
➡ Run `bash setup.sh` again to rebuild it.

**Q:** Slow transcription?  
➡ Use smaller models (`tiny`, `base`) for faster results.

---

## 📄 License

## 🧾 License

This project is released under the **MIT License (© 2025 Baldari.dev)**.  
It uses external open-source components:
- [OpenAI Whisper](https://github.com/openai/whisper) — MIT License  
- [PyTorch](https://pytorch.org/) — BSD License  

See the [LICENSE](./LICENSE) file for details.
