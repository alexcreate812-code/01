@echo off
setlocal EnableExtensions

set "ROOT=%~dp0"
set "LOG=%ROOT%windows-dwm-mpo-fix.log"

echo [%date% %time%] DWM/MPO fix started > "%LOG%"

echo Disabling Windows transparency effects... >> "%LOG%"
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize" /v EnableTransparency /t REG_DWORD /d 0 /f >> "%LOG%" 2>&1

echo Disabling DWM Multi-Plane Overlay... >> "%LOG%"
reg add "HKLM\SOFTWARE\Microsoft\Windows\Dwm" /v OverlayTestMode /t REG_DWORD /d 5 /f >> "%LOG%" 2>&1
set "RC=%ERRORLEVEL%"

echo Applying Codex profile/render reset... >> "%LOG%"
call "%ROOT%run-codex-elevated-render-reset.cmd" >> "%LOG%" 2>&1

echo [%date% %time%] DWM/MPO fix finished with registry code %RC% >> "%LOG%"
echo.
echo DWM/MPO registry fix applied if registry code is 0.
echo A full Windows restart is usually required for OverlayTestMode to take effect.
echo Log: %LOG%
pause
exit /b %RC%
