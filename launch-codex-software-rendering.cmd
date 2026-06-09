@echo off
setlocal

set "ROOT=%~dp0"
set "SCRIPT=%ROOT%tools\repair-codex-ui.ps1"

echo Restarting Codex with software rendering enabled.
echo Project files will not be changed.
echo.

powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%SCRIPT%"

echo.
echo If the UI is still incomplete, run repair-codex-hard-reset.cmd.
pause
