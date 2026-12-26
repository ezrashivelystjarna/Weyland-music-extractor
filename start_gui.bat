@echo off
cd /d "%~dp0"
echo ==================================================
echo          YouTube Downloader + Auto-Cutter
echo ==================================================
echo.
rem Only call pip when a library is missing: it can stall on the network and hold up every launch.
python -c "import sys; from importlib.util import find_spec as f; sys.exit(not all(map(f, ('customtkinter', 'yt_dlp', 'PIL', 'winsdk'))))"
if errorlevel 1 (
    echo [1/2] Installing requirements, this can take a minute...
    python -m pip install -r requirements.txt
) else (
    echo [1/2] Requirements already installed.
)
echo.
echo [2/2] Launching Application...
python gui.py
pause
