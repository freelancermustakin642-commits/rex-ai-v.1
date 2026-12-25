@echo off
title Build REX
cd /d "%~dp0"
set "DN=%ProgramFiles%\dotnet"
set "PW=%ProgramFiles%\PowerShell\7\pwsh.exe"
set "PATH=%DN%;%PATH%"
dotnet --list-sdks 2>nul | findstr /b "10." >nul || winget install -e --id Microsoft.DotNet.SDK.10
dotnet --list-sdks 2>nul | findstr /b "10." >nul || goto fail
if not exist "%PW%" winget install -e --id Microsoft.PowerShell
if not exist "%PW%" goto fail
mkdir models\audio models\tmp 2>nul
set "S=https://github.com/k2-fsa/sherpa-onnx/releases/download"
if not exist models\audio\silero_vad.onnx curl.exe -fL -o models\audio\silero_vad.onnx %S%/asr-models/silero_vad.onnx || goto fail
if not exist models\audio\gtcrn_simple.onnx curl.exe -fL -o models\audio\gtcrn_simple.onnx %S%/speech-enhancement-models/gtcrn_simple.onnx || goto fail
curl.exe -fL -o models\tmp\kws.tar.bz2 %S%/kws-models/sherpa-onnx-kws-zipformer-gigaspeech-3.3M-2024-01-01.tar.bz2 || goto fail
tar -xjf models\tmp\kws.tar.bz2 -C models\audio || goto fail
"%PW%" -NoProfile -ExecutionPolicy Bypass -File scripts\package.ps1 || goto fail
start "" "dist\release\REX-Setup-0.9.0.exe"
echo REX installer khulche.
pause
exit /b 0
:fail
echo.
echo Build hoyni. Upore ja lekha ache tar screenshot pathan.
pause
exit /b 1
