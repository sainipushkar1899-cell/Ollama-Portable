@echo off
setlocal enabledelayedexpansion

echo [1/4] Downloading binaries...
curl -L "https://huggingface.co/datasets/Saini-Deve99/Ollama-Portable-Models/resolve/main/binaries.zip" -o binaries.zip

echo [2/4] Extracting binaries...
powershell -Command "Expand-Archive -Path 'binaries.zip' -DestinationPath '.' -Force"

echo [3/4] Downloading models...
curl -L "https://huggingface.co/datasets/Saini-Deve99/Ollama-Portable-Models/resolve/main/models.zip" -o models.zip

echo [4/4] Extracting models...
powershell -Command "Expand-Archive -Path 'models.zip' -DestinationPath '.' -Force"

del binaries.zip
del models.zip

echo Assets downloaded and extracted successfully.
