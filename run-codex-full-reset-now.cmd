@echo off
setlocal EnableExtensions

set "ROOT=%~dp0"
set "SCRIPT=%ROOT%tools\repair-codex-ui.ps1"
set "LOG=%ROOT%codex-full-reset-runner.log"

echo [%date% %time%] runner started > "%LOG%"
echo script=%SCRIPT% >> "%LOG%"
echo [%date% %time%] launching repair script >> "%LOG%"
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%SCRIPT%" -FullProfileReset >> "%LOG%" 2>&1
set "RC=%ERRORLEVEL%"
echo [%date% %time%] repair script exited with code %RC% >> "%LOG%"

exit /b %RC%
