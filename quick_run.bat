@echo off
cd /d "%~dp0"
echo ========================================
echo Flutter Quick Run
echo ========================================
echo.

if exist pubspec.yaml (
    echo Getting dependencies...
    call flutter pub get
    echo.
    echo Running on Chrome...
    flutter run -d chrome
) else (
    echo ERROR: pubspec.yaml not found!
    echo Please run this from the flutter_application_1 directory
    pause
)

