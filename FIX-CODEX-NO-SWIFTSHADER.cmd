@echo off
setlocal EnableExtensions

set "ROOT=%~dp0"
set "SCRIPT=%ROOT%tools\launch-codex-no-swiftshader.ps1"
set "LOG=%ROOT%fix-codex-no-swiftshader.log"

echo [%date% %time%] Codex no-SwiftShader fix started > "%LOG%"
echo Script=%SCRIPT% >> "%LOG%"

net session >nul 2>&1
if errorlevel 1 (
  echo Requesting Administrator elevation...
  echo [%date% %time%] Not elevated; requesting UAC. >> "%LOG%"
  powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "Start-Process -FilePath 'cmd.exe' -ArgumentList '/c ""%~f0""' -WorkingDirectory '%ROOT%' -Verb RunAs" >> "%LOG%" 2>&1
  echo [%date% %time%] Elevation request returned %ERRORLEVEL%. >> "%LOG%"
  exit /b %ERRORLEVEL%
)

powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%SCRIPT%" -Workspace "%ROOT%" >> "%LOG%" 2>&1
set "RC=%ERRORLEVEL%"

echo [%date% %time%] Codex no-SwiftShader fix finished with code %RC%. >> "%LOG%"
echo.
echo Done. Log: %LOG%
pause
exit /b %RC%
