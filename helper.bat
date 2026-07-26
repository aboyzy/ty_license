@echo off
chcp 65001 >nul

:: Check for admin privileges
net session >nul 2>&1
if %errorlevel% neq 0 (
    powershell -Command "Start-Process cmd -ArgumentList '/c cd /d %cd% && %~s0' -Verb RunAs"
    exit /b
)

echo ========================================
echo     Typora Activation Tool
echo ========================================
echo.
echo [1/2] Running injection...
call node_inject.exe
if errorlevel 1 (
    echo Injection failed!
    pause
    exit /b 1
)
echo.
echo [2/2] Generating license...
echo.
echo ----------------------------------------
call license-gen.exe
echo ----------------------------------------
echo.
echo ========================================
echo Done! Start Typora and use the license above
echo ========================================
pause
