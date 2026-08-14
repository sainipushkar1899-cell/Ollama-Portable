# 🚀 OllamaPortable

**OllamaPortable** is a lightweight, self-contained distribution that allows you to run powerful AI models directly from a USB drive or a local folder on Windows—**zero installation, zero internet (after first run), and zero host-system modifications.**

## 🌟 Key Features

- **🔌 True Portability**: Carry your AI in your pocket. Plug into any Windows PC and start chatting.
- **🌐 Zero-Internet (Offline)**: Once the initial assets are downloaded, the system works entirely offline.
- **⚡ Low Friction**: No need for administrative privileges or complex environment setup.
- **💻 Hardware Agnostic**: Optimized for CPU-only fallback, but automatically leverages CUDA/Vulkan if supported by the host machine.
- **📦 Bundled Models**: Comes pre-configured with high-performance models like `Qwen2.5-Coder:3b`.

---

## 🛠️ Setup & Quick Start

### 1. Installation
Simply clone this repository or download the ZIP file and move it to your preferred location (e.g., a USB stick).

### 2. First-Run Setup (Internet Required ⚠️)
The first time you launch the application, it will automatically download the required binaries and model files from Hugging Face to keep the initial repository size small.

1. Double-click `run_portable.bat`.
2. The script will detect missing files and trigger `download_assets.bat`.
3. Once the download and extraction are complete, the AI engine will start automatically.

### 3. Daily Usage (Fully Offline 🔋)
After the first run, you can move the folder to a machine with **no internet connection**.

1. Run `run_portable.bat`.
2. Interact with the model via the terminal.
3. When finished, the script will automatically shut down the server and wipe the temporary session files for a clean exit.

---

## 📂 Directory Structure

```text
.
├── lib/                # Ollama binary dependencies (CPU, CUDA, Vulkan)
├── models/             # Pre-downloaded model data (Blobs & Manifests)
├── ollama.exe          # The main AI engine executable
├── run_portable.bat    # One-click launcher & session manager
├── download_assets.bat # Initial setup script (Hugging Face downloader)
└── README.md           # Project documentation
```

## ⚙️ How It Works

`run_portable.bat` manages the environment by:
1. **Setting Local Paths**: Redirects `OLLAMA_MODELS` and `OLLAMA_HOME` to the portable directory, ensuring no data is written to the host's `C:\Users` folder.
2. **Isolated Temp Space**: Redirects Windows `TEMP` and `TMP` variables to a local folder to prevent polluting the host system.
3. **Automated Lifecycle**: Starts the Ollama server in the background, runs the model, and performs a cleanup of the `temp/` directory upon exit.

## 🤝 Contributing

We welcome contributions! If you have a bug report or want to suggest a new bundled model, please see [CONTRIBUTING.md](CONTRIBUTING.md).

## 📜 License

Distributed under the MIT License. See `LICENSE` for more information.

---

*Built for privacy, portability, and performance.*
