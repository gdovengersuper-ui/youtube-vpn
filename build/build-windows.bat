@echo off
setlocal
cd /d "%~dp0..\client\flutter"
where flutter >nul 2>nul
if errorlevel 1 (
  echo Flutter SDK not found. Install Flutter and add flutter\bin to PATH.
  exit /b 1
)
flutter create --platforms=windows .
if errorlevel 1 exit /b 1
flutter pub get
if errorlevel 1 exit /b 1
flutter build windows --release
if errorlevel 1 exit /b 1
echo Build output: client\flutter\build\windows\x64\runner\Release
echo NOTE: This is currently only the UI shell, not a working VPN tunnel.
endlocal
