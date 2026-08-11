@echo off
SETLOCAL

set "DRIVE_PATH=%~dp0"

if not exist "%DRIVE_PATH%ollama.exe" (
    echo [ERROR] ollama.exe not found.
    pause
    exit
)

set "OLLAMA_MODELS=%DRIVE_PATH%models"
set "OLLAMA_LLM_LIBRARY=%DRIVE_PATH%lib\ollama"
set "OLLAMA_HOME=%DRIVE_PATH%.ollama"
set "OLLAMA_HOST=127.0.0.1:11434"
set "TEMP=%DRIVE_PATH%temp"
set "TMP=%DRIVE_PATH%temp"

if not exist "%DRIVE_PATH%temp" mkdir "%DRIVE_PATH%temp"

echo ---------------------------------------------------
echo  TITAN AI — OFFLINE MODE
echo  MODEL : Qwen2.5-Coder:3b
echo  STATUS: No internet needed. No host writes.
echo ---------------------------------------------------

echo [1/3] Starting engine...
start /b "" "%DRIVE_PATH%ollama.exe" serve

echo [2/3] Waiting for server...
timeout /t 10 /nobreak >nul

echo [3/3] Loading model...
"%DRIVE_PATH%ollama.exe" run qwen2.5-coder:3b

echo.
echo Shutting down and wiping session...
taskkill /f /im ollama.exe >nul 2>&1
rd /s /q "%DRIVE_PATH%temp" >nul 2>&1
mkdir "%DRIVE_PATH%temp"
echo Safe to unplug now.
pause