# Gemini CLI – Native Voice Output & Anti-Duplication Fix (English)

> **Author's Note:** I am not a corporate developer – just a regular, stubborn Czech guy who got fed up with Gemini CLI duplicating the end of longer responses and repeating sentences mid-speech during voice coding. I built this local filter with native English and Czech voices and am sharing it freely so nobody else has to waste hours debugging the same bug.

## What This Fix Does
1. **Eliminates the Gemini CLI trailing sentence duplication bug:** Automatically inspects outgoing response sentences and strips duplicated fragments before audio synthesis.
2. **Natural English voices out of the box:** Supports neural **Jenny** (`en-US-JennyNeural`), **Guy** (`en-US-GuyNeural`), British **Sonia** (`en-GB-SoniaNeural`), and offline Windows **SAPI** voice.
3. **Clean speech filtering:** Replaces raw code blocks, long file paths, and URLs with concise spoken placeholders (`code block`, `file path`, `link`).

## Prerequisites (Windows)
* **PowerShell 7** (`pwsh`) – install via: `winget install Microsoft.PowerShell`
* **Python + edge-tts** – install via: `pip install edge-tts`
* **FFmpeg** – install via: `winget install Gyan.FFmpeg` (must be available in your system `PATH`)

## Installation (`EN` folder)
1. Copy the files from the **`EN`** folder (`cti_odpoved.ps1`, `prepni.ps1`) along with the root **`settings.json`** into your user config directory:
   `%USERPROFILE%\.gemini\` (typically `C:\Users\YourName\.gemini\`).
2. If you already have an existing `settings.json`, simply merge the `"hooks"` block into it.
3. Launch `gemini` in your terminal.

## In-Chat Voice Commands
* **`jenny`** – switch to female US voice Jenny (default)
* **`guy`** – switch to male US voice Guy
* **`sonia`** – switch to female UK voice Sonia
* **`sapi`** – switch to offline Windows SAPI voice (no internet required)
* **`code on` / `code off`** – toggle reading raw code blocks and symbols
* **`stop` / `quiet`** (or press **`Esc`**) – immediately silence playback
