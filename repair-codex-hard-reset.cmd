@echo off
setlocal

set "ROOT=%~dp0"
set "SCRIPT=%ROOT%tools\repair-codex-ui.ps1"

echo This will close Codex, reset its Chromium/Electron rendering profile, and restart Codex.
echo Project files will not be deleted.
echo.

powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%SCRIPT%" -FullProfileReset

echo.
echo If Codex did not restart, open it from the Start menu.
pause
