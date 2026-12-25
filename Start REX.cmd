@echo off
rem Opens REX. If it is already open, this brings its cockpit back.
cd /d "%~dp0"
if not exist "dist\v2\RexSpatial.exe" (echo REX is not built yet. Run setup.ps1 first. & pause & exit /b 1)
tasklist /fi "imagename eq Rex.exe" | find /i "Rex.exe" >nul && "dist\app\rex-cli.exe" quit >nul
start "" "dist\v2\RexSpatial.exe"
