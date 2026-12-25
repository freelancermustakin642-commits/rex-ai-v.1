@echo off
title Build and Install REX AI
color 0B
echo ====================================================
echo          REX AI - Auto Installer Builder
echo ====================================================
echo.

:: Check current directory first, then default Downloads path
if exist "BUILD_REX.cmd" (
    echo [1/2] REX project folder found here. Starting build...
    call BUILD_REX.cmd
    exit /b %errorlevel%
)

if exist "Rex\BUILD_REX.cmd" (
    cd /d "Rex"
    echo [1/2] REX subfolder found. Starting build...
    call BUILD_REX.cmd
    exit /b %errorlevel%
)

set "REX_DIR=C:\Users\W11\Downloads\Rex\Rex"
if exist "%REX_DIR%\BUILD_REX.cmd" (
    cd /d "%REX_DIR%"
    echo [1/2] Found REX at %REX_DIR%. Starting build...
    call BUILD_REX.cmd
    exit /b %errorlevel%
)

echo [ERROR] Rex project folder pawa jayni!
echo Ei file-ti copy kore apnar "C:\Users\W11\Downloads\Rex\Rex" folder-er bhetore rekhe double-click korun.
pause
exit /b 1
