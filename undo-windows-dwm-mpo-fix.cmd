@echo off
setlocal

set "LOG=%~dp0windows-dwm-mpo-fix-undo.log"

echo [%date% %time%] DWM/MPO fix undo started > "%LOG%"
reg delete "HKLM\SOFTWARE\Microsoft\Windows\Dwm" /v OverlayTestMode /f >> "%LOG%" 2>&1
set "RC=%ERRORLEVEL%"
echo [%date% %time%] undo finished with code %RC% >> "%LOG%"

echo.
echo OverlayTestMode removal attempted. A full Windows restart is usually required.
echo Log: %LOG%
pause
exit /b %RC%
