# OllamaPortable

**OllamaPortable** is a lightweight, self‑contained package that lets you run a local AI model directly from a USB stick on any Windows PC—no internet connection, no heavyweight setup, and no installation required.

## Overview

- **Portability**: Simply plug the USB stick into a Windows machine and run the model.
- **Zero‑Internet**: Works entirely offline; all binaries and model files are stored on the stick.
- **Compatibility**: Runs on basic Windows PCs without needing GPU drivers (CPU‑only fallback is included) and also supports CUDA‑enabled machines when the appropriate libraries are present.
- **Self‑Contained**: Includes the Ollama executable, required DLLs, and a set of pretrained models.

## Features

- Pre‑bundled `ollama.exe` with CPU‑only binaries.
- Optional CUDA and Vulkan support via the `lib/ollama/` sub‑folders.
- Several ready‑to‑use models (Gemma, Kimi, Minimax, Qwen…) stored under `models/`.
- Simple one‑click launch via `run_portable.bat`.

## Requirements

- Windows 10 or later (both 64‑bit and 32‑bit should work, but 64-bit is recommended).
- No internet connection required.
- (Optional) For GPU‑accelerated inference, ensure the appropriate CUDA runtime is installed on the host machine. The bundled CUDA DLLs will be used if present.

## Setup & Usage

1. **Copy the folder** to a USB stick (or any external drive).
2. Plug the USB stick into a Windows PC.
3. Open a command prompt, navigate to the folder, and run:
   ```
   run_portable.bat
   ```
   This script sets the necessary environment variables and starts the Ollama server.
4. Once the server is up, you can interact with the model using the Ollama CLI:
   ```
   ollama run <model-name>
   ```
   Replace `<model-name>` with one of the available models.

## Download Models

To keep this repository lightweight, the large model files and binaries are hosted on Hugging Face. You will need to download them manually into the `models/` and `lib/` folders.

1. Visit the model repository: [Hugging Face - Saini-Deve99/Ollama-Portable-Models](https://huggingface.co/datasets/Saini-Deve99/Ollama-Portable-Models)
2. Download the required blobs and manifests.
3. Place them in the `models/` directory following the structure:
   - `models/blobs/`
   - `models/manifests/`

Alternatively, use the provided download script (if available) or `curl`/`wget` to fetch the weights.

## Directory Structure

```
.
├─ lib/                # Ollama binary dependencies (CPU, CUDA, Vulkan)
├─ models/             # Pre‑downloaded model data
├─ ollama.exe          # Main executable
├─ run_portable.bat    # Launcher script (sets PATH and starts server)
├─ temp/               # Temporary files (ignored by Git)
└─ README.md           # This documentation
```

## Contributing

Contributions are welcome! See the [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines on how to propose changes, report bugs, or improve documentation.

## License

This project is licensed under the MIT License – see the [LICENSE](LICENSE) file for details.

---

*Feel free to customize this README further to reflect any additional details or usage notes specific to your distribution.*
