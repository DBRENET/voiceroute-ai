@echo off
echo.
echo  ========================================
echo   VoiceRoute AI - Lancement du serveur
echo  ========================================
echo.

:: Check Python
python --version >nul 2>&1
if %errorlevel% neq 0 (
    python3 --version >nul 2>&1
    if %errorlevel% neq 0 (
        echo Python non trouve. Ouverture directe du fichier HTML...
        start "" "%~dp0index.html"
        pause
        exit /b
    )
    set PYTHON=python3
) else (
    set PYTHON=python
)

echo  Demarrage du serveur local sur http://localhost:8765
echo  Ferme cette fenetre pour arreter le serveur.
echo.

:: Start server in background and open browser
start "" "http://localhost:8765"
timeout /t 1 /nobreak >nul
cd /d "%~dp0"
%PYTHON% -m http.server 8765
