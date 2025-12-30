@echo off
cd /d "%~dp0"
echo ========================================
echo Starting Android Emulator and App
echo ========================================
echo.

echo Step 1: Launching Android Emulator...
start /B flutter emulators --launch Pixel_3a_API_34_extension_level_7_x86_64

echo.
echo Waiting for emulator to boot (this may take 1-2 minutes)...
echo Please wait until you see the Android home screen in the emulator window.
echo.
timeout /t 30 /nobreak >nul

echo.
echo Step 2: Checking if emulator is ready...
flutter devices

echo.
echo Step 3: Running the app...
echo If emulator is ready, the app will launch automatically.
echo.
flutter run

pause


