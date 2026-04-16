#!/bin/bash

cd "$(dirname "$0")/_internal/data"

export PATH="/opt/homebrew/bin:/usr/local/bin:$PATH"

UV_BIN="uv"
VENV_DIR="../../.venv"
VENV_PYTHON="$VENV_DIR/bin/python"
VENV_ACTIVATE="$VENV_DIR/bin/activate"
DEPENDENCIES=(
    requests
    colorama
    pycryptodome
    progress
    "emoji==1.7"
    ffmpeg-python
    "numpy==1.26.4"
    opencv-python
    faker
    pillow
    "flet==0.24.1"
    "flet-contrib==2024.3.6"
    playwright
    tempmail-python
    tqdm
    zendriver
    hwid
    cloudscraper
    curl-cffi
)
RUNTIME_SO="pyarmor_runtime_005957/darwin_aarch64/pyarmor_runtime.so"
IOS_BIN="resource/ios_arm64"
IPATOOL_BIN="resource/ipatool_arm64"

if ! command -v "$UV_BIN" >/dev/null 2>&1; then
    echo "[ERROR] uv is not installed or not in PATH"
    exit 1
fi

if [ ! -d "$VENV_DIR" ]; then
    echo "[INFO] Creating virtual environment with uv (Python 3.11)..."
    "$UV_BIN" venv --python 3.11 "$VENV_DIR" || exit 1
fi

if [ ! -f "$VENV_ACTIVATE" ]; then
    echo "[ERROR] Virtual environment activation script not found at $VENV_ACTIVATE"
    exit 1
fi

echo "[INFO] Activating virtual environment..."
. "$VENV_ACTIVATE"

if [ ! -x "$VENV_PYTHON" ]; then
    echo "[ERROR] Virtual environment Python not found at $VENV_PYTHON"
    exit 1
fi

echo "[INFO] Syncing Python dependencies with uv..."
"$UV_BIN" pip install "${DEPENDENCIES[@]}" || exit 1

if [ -f "$RUNTIME_SO" ]; then
    echo "[INFO] Fixing quarantine for $RUNTIME_SO"
    xattr -d com.apple.quarantine "$RUNTIME_SO" 2>/dev/null
    echo "[INFO] Removing old signature from $RUNTIME_SO"
    codesign --remove-signature "$RUNTIME_SO" 2>/dev/null
    echo "[INFO] Signing $RUNTIME_SO"
    codesign -s - --force "$RUNTIME_SO"
else
    echo "[ERROR] Runtime .so not found at $RUNTIME_SO"
    exit 1
fi

if [ -f "$IOS_BIN" ]; then
    echo "[INFO] Fixing quarantine for $IOS_BIN"
    xattr -d com.apple.quarantine "$IOS_BIN" 2>/dev/null
    echo "[INFO] Removing old signature from $IOS_BIN"
    codesign --remove-signature "$IOS_BIN" 2>/dev/null
    echo "[INFO] Signing $IOS_BIN"
    codesign -s - --force "$IOS_BIN"
fi

if [ -f "$IPATOOL_BIN" ]; then
    echo "[INFO] Fixing quarantine for $IPATOOL_BIN"
    xattr -d com.apple.quarantine "$IPATOOL_BIN" 2>/dev/null
    echo "[INFO] Removing old signature from $IPATOOL_BIN"
    codesign --remove-signature "$IPATOOL_BIN" 2>/dev/null
    echo "[INFO] Signing $IPATOOL_BIN"
    codesign -s - --force "$IPATOOL_BIN"
fi

echo "[INFO] Running main.py..."
"$VENV_PYTHON" main.py
