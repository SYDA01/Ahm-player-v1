@echo off
setlocal enabledelayedexpansion

cd /d "%~dp0"

set "PY_CMD="
python -c "import sys" >nul 2>&1
if %errorlevel%==0 (
    set "PY_CMD=python"
) else if exist "%LOCALAPPDATA%\Python\bin\python.exe" (
    set "PY_CMD=%LOCALAPPDATA%\Python\bin\python.exe"
) else if exist "%LOCALAPPDATA%\Python\pythoncore-3.15-64\python.exe" (
    set "PY_CMD=%LOCALAPPDATA%\Python\pythoncore-3.15-64\python.exe"
) else (
    echo [ERROR] Python executable tidak ditemukan.
    exit /b 1
)

echo Menggunakan Python: "%PY_CMD%"

if not exist "assets\icon.ico" (
    echo Membuat ikon aplikasi...
    "%PY_CMD%" "assets\generate_icon.py"
    if errorlevel 1 exit /b 1
)

if not exist "assets\mpv\libmpv-2.dll" (
    echo [ERROR] assets\mpv\libmpv-2.dll tidak ditemukan!
    exit /b 1
)

echo Membangun Ahm.exe dengan PyInstaller...
"%PY_CMD%" -m PyInstaller ^
    --noconfirm ^
    --clean ^
    --onefile ^
    --noconsole ^
    --name Ahm ^
    --icon "assets\icon.ico" ^
    --add-binary "assets\mpv\libmpv-2.dll;." ^
    --add-binary "assets\js\qjs.exe;assets\js" ^
    --add-data "assets\icon.ico;assets" ^
    --add-data "assets\icon.png;assets" ^
    --collect-all customtkinter ^
    --collect-all yt_dlp ^
    --collect-all yt_dlp_ejs ^
    --hidden-import mpv ^
    --hidden-import PIL._tkinter_finder ^
    "main.py"

if errorlevel 1 (
    echo [ERROR] Build gagal!
    exit /b 1
)

echo.
echo [SUKSES] Build selesai: %~dp0dist\Ahm.exe
endlocal
