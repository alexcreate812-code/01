@echo off
setlocal EnableExtensions

set "ROOT=%~dp0"
set "BRIDGE=%ROOT%tools\codex-url-opener-bridge.ps1"
set "LOG=%ROOT%codex-url-opener-install.log"
set "QUEUE=%ROOT%.codex-url-opener"
set "STARTUP=%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup"
set "LAUNCHER=%STARTUP%\Codex URL Opener Bridge.cmd"

echo [%date% %time%] Installing Codex URL Opener Bridge > "%LOG%"
echo Root=%ROOT% >> "%LOG%"
echo Bridge=%BRIDGE% >> "%LOG%"
echo Queue=%QUEUE% >> "%LOG%"
echo Startup=%STARTUP% >> "%LOG%"
echo User=%USERNAME% >> "%LOG%"

if /I "%USERNAME%"=="CodexSandboxOnline" (
  echo.
  echo This installer must be run from the real Windows desktop user, not from CodexSandboxOnline.
  echo Open this file in Windows Explorer and double-click it:
  echo %~f0
  echo.
  echo [%date% %time%] Refused sandbox user install. >> "%LOG%"
  pause
  exit /b 2
)

if not exist "%BRIDGE%" (
  echo Bridge script missing: "%BRIDGE%" >> "%LOG%"
  echo Bridge script missing.
  pause
  exit /b 1
)

if not exist "%STARTUP%" mkdir "%STARTUP%"
if not exist "%QUEUE%" mkdir "%QUEUE%"

(
  echo @echo off
  echo powershell.exe -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File "%BRIDGE%" -Workspace "%ROOT%" -QueueRoot "%QUEUE%"
) > "%LAUNCHER%"

echo Launcher=%LAUNCHER% >> "%LOG%"

start "" /min powershell.exe -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File "%BRIDGE%" -Workspace "%ROOT%" -QueueRoot "%QUEUE%"
echo [%date% %time%] Bridge started and installed to Startup. >> "%LOG%"

echo.
echo Codex URL Opener Bridge installed.
echo Log: %LOG%
echo.
exit /b 0
