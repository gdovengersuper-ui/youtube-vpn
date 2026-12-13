@echo off
setlocal
cd /d "%~dp0..\client\flutter"
where flutter >nul 2>nul
if errorlevel 1 (
  echo Flutter SDK not found. Install Flutter and add flutter\bin to PATH.
  exit /b 1
)
flutter create --platforms=android .
if errorlevel 1 exit /b 1
flutter pub get
if errorlevel 1 exit /b 1
flutter build apk --release
if errorlevel 1 exit /b 1
echo APK output: client\flutter\build\app\outputs\flutter-apk\app-release.apk
echo NOTE: This is currently only the UI shell, not a working VPN tunnel.
endlocal
