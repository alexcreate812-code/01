@echo off
setlocal

set "ROOT=%~dp0"
set "SCRIPT=%ROOT%tools\repair-codex-ui.ps1"

echo This will close Codex, reset its Chromium/Electron rendering profile, and restart Codex with GPU/DirectComposition disabled.
echo Project files will not be changed.
echo.

powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%SCRIPT%" -FullProfileReset

echo.
echo If Codex did not restart, open launch-codex-software-rendering.cmd.
pause
