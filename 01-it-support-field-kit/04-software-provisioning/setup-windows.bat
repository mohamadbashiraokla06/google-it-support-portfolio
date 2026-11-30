@echo off
title IT Support - Automated Windows Software Provisioning
echo ===================================================
echo   Starting Automated Software Installation (winget)
echo ===================================================
echo.

:: Update winget sources first
winget source update

:: --- Core Utilities ---
echo [1/7] Installing 7-Zip...
winget install --id 7zip.7zip -e --silent --accept-package-agreements --accept-source-agreements

echo [2/7] Installing Notepad++...
winget install --id Notepad++.Notepad++ -e --silent --accept-package-agreements --accept-source-agreements

echo [3/7] Installing VLC Media Player...
winget install --id VideoLAN.VLC -e --silent --accept-package-agreements --accept-source-agreements

:: --- IT Support & Diagnostics ---
echo [4/7] Installing CrystalDiskInfo...
winget install --id CrystalDewWorld.CrystalDiskInfo -e --silent --accept-package-agreements --accept-source-agreements

echo [5/7] Installing Wireshark...
winget install --id WiresharkFoundation.Wireshark -e --silent --accept-package-agreements --accept-source-agreements

:: --- Development & CLI ---
echo [6/7] Installing Git...
winget install --id Git.Git -e --silent --accept-package-agreements --accept-source-agreements

echo [7/7] Installing Visual Studio Code...
winget install --id Microsoft.VisualStudioCode -e --silent --accept-package-agreements --accept-source-agreements

echo.
echo ===================================================
echo   All packages processed successfully!
echo ===================================================
pause