@echo off
setlocal EnableExtensions

set "ROOT=%~dp0"
set "LOG=%ROOT%system-stability-repair-admin.log"
set "CPVERIFY=C:\Program Files (x86)\Crypto Pro\CSP\cpverify.exe"

echo [%date% %time%] System stability repair started > "%LOG%"
echo Computer: %COMPUTERNAME% >> "%LOG%"
echo User: %USERNAME% >> "%LOG%"

echo. >> "%LOG%"
echo === Admin check === >> "%LOG%"
net session >> "%LOG%" 2>&1
if errorlevel 1 (
  echo Requesting Administrator elevation...
  echo.
  echo This repair must run as Administrator.
  echo A Windows UAC prompt should appear now.
  echo If no UAC prompt appears, right-click this file and choose "Run as administrator".
  echo Log: %LOG%
  echo.
  echo [%date% %time%] Not elevated; requesting UAC elevation. >> "%LOG%"
  powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "Start-Process -FilePath 'cmd.exe' -ArgumentList '/c ""%~f0""' -WorkingDirectory '%ROOT%' -Verb RunAs" >> "%LOG%" 2>&1
  echo [%date% %time%] Elevation request returned exit code %ERRORLEVEL%. >> "%LOG%"
  echo Waiting here so the window does not silently close.
  pause
  exit /b %ERRORLEVEL%
)

echo. >> "%LOG%"
echo === Basic system diagnostics === >> "%LOG%"
powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "(Get-Date).ToUniversalTime().ToString('o') | Set-Content -LiteralPath '%ROOT%system-stability-repair-started-utc.txt' -Encoding ASCII" >> "%LOG%" 2>&1
ver >> "%LOG%" 2>&1
whoami /all >> "%LOG%" 2>&1
systeminfo >> "%LOG%" 2>&1

echo. >> "%LOG%"
echo === Driver snapshot === >> "%LOG%"
driverquery /v /fo table >> "%LOG%" 2>&1

echo. >> "%LOG%"
echo === Recent System errors/warnings before repair === >> "%LOG%"
wevtutil qe System /q:"*[System[(Level=1 or Level=2 or Level=3) and TimeCreated[timediff(@SystemTime) <= 604800000]]]" /f:text /c:120 >> "%LOG%" 2>&1

echo. >> "%LOG%"
echo === Recent Application errors/warnings before repair === >> "%LOG%"
wevtutil qe Application /q:"*[System[(Level=1 or Level=2 or Level=3) and TimeCreated[timediff(@SystemTime) <= 604800000]]]" /f:text /c:120 >> "%LOG%" 2>&1

echo. >> "%LOG%"
echo === Disable overlay / composition risk factors === >> "%LOG%"
taskkill /f /im GameBar.exe /t >> "%LOG%" 2>&1
taskkill /f /im GameBarFTServer.exe /t >> "%LOG%" 2>&1
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize" /v EnableTransparency /t REG_DWORD /d 0 /f >> "%LOG%" 2>&1
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\GameDVR" /v AppCaptureEnabled /t REG_DWORD /d 0 /f >> "%LOG%" 2>&1
reg add "HKCU\System\GameConfigStore" /v GameDVR_Enabled /t REG_DWORD /d 0 /f >> "%LOG%" 2>&1
reg add "HKCU\Software\Microsoft\GameBar" /v AllowAutoGameMode /t REG_DWORD /d 0 /f >> "%LOG%" 2>&1
reg add "HKCU\Software\Microsoft\GameBar" /v AutoGameModeEnabled /t REG_DWORD /d 0 /f >> "%LOG%" 2>&1
reg add "HKCU\Software\Microsoft\GameBar" /v ShowStartupPanel /t REG_DWORD /d 0 /f >> "%LOG%" 2>&1
reg add "HKCU\Software\Microsoft\GameBar" /v UseNexusForGameBarEnabled /t REG_DWORD /d 0 /f >> "%LOG%" 2>&1
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\GameDVR" /v AudioCaptureEnabled /t REG_DWORD /d 0 /f >> "%LOG%" 2>&1
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\GameDVR" /v CursorCaptureEnabled /t REG_DWORD /d 0 /f >> "%LOG%" 2>&1
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\GameDVR" /v HistoricalCaptureEnabled /t REG_DWORD /d 0 /f >> "%LOG%" 2>&1
reg add "HKCU\Control Panel\Desktop\WindowMetrics" /v MinAnimate /t REG_SZ /d 0 /f >> "%LOG%" 2>&1
reg add "HKCU\Software\Microsoft\Windows\DWM" /v EnableAeroPeek /t REG_DWORD /d 0 /f >> "%LOG%" 2>&1
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v TaskbarAnimations /t REG_DWORD /d 0 /f >> "%LOG%" 2>&1
reg add "HKCU\Software\Microsoft\Avalon.Graphics" /v DisableHWAcceleration /t REG_DWORD /d 1 /f >> "%LOG%" 2>&1
setx ELECTRON_DISABLE_GPU 1 >> "%LOG%" 2>&1
setx ANGLE_DEFAULT_PLATFORM swiftshader >> "%LOG%" 2>&1
setx LIBGL_ALWAYS_SOFTWARE 1 >> "%LOG%" 2>&1
setx QT_OPENGL software >> "%LOG%" 2>&1
reg add "HKLM\SOFTWARE\Microsoft\Windows\Dwm" /v OverlayTestMode /t REG_DWORD /d 5 /f >> "%LOG%" 2>&1
reg add "HKLM\SYSTEM\CurrentControlSet\Control\GraphicsDrivers" /v HwSchMode /t REG_DWORD /d 1 /f >> "%LOG%" 2>&1

echo. >> "%LOG%"
echo === CryptoPro CSP checksum repair === >> "%LOG%"
sc.exe query CProCtrl >> "%LOG%" 2>&1
sc.exe qc CProCtrl >> "%LOG%" 2>&1
if exist "%CPVERIFY%" (
  for %%F in (
    "C:\WINDOWS\system32\certenroll.dll"
    "C:\WINDOWS\system32\crypt32.dll"
    "C:\WINDOWS\system32\cryptsp.dll"
    "C:\WINDOWS\system32\inetcomm.dll"
    "C:\WINDOWS\system32\kerberos.dll"
    "C:\WINDOWS\system32\msi.dll"
    "C:\WINDOWS\system32\rastls.dll"
    "C:\WINDOWS\system32\schannel.dll"
    "C:\WINDOWS\system32\sspicli.dll"
    "C:\WINDOWS\system32\wininet.dll"
    "C:\WINDOWS\SysWOW64\certenroll.dll"
    "C:\WINDOWS\SysWOW64\crypt32.dll"
    "C:\WINDOWS\SysWOW64\cryptsp.dll"
    "C:\WINDOWS\SysWOW64\inetcomm.dll"
    "C:\WINDOWS\SysWOW64\kerberos.dll"
    "C:\WINDOWS\SysWOW64\msi.dll"
    "C:\WINDOWS\SysWOW64\rastls.dll"
    "C:\WINDOWS\SysWOW64\schannel.dll"
    "C:\WINDOWS\SysWOW64\sspicli.dll"
    "C:\WINDOWS\SysWOW64\wininet.dll"
  ) do (
    "%CPVERIFY%" -addreg -file %%~F >> "%LOG%" 2>&1
  )
) else (
  echo cpverify.exe not found at "%CPVERIFY%" >> "%LOG%"
)

echo. >> "%LOG%"
echo === Verify critical repair keys === >> "%LOG%"
reg query "HKLM\SOFTWARE\Microsoft\Windows\Dwm" /v OverlayTestMode >> "%LOG%" 2>&1
reg query "HKLM\SYSTEM\CurrentControlSet\Control\GraphicsDrivers" /v HwSchMode >> "%LOG%" 2>&1

echo. >> "%LOG%"
echo === DISM RestoreHealth === >> "%LOG%"
dism.exe /Online /Cleanup-Image /RestoreHealth >> "%LOG%" 2>&1

echo. >> "%LOG%"
echo === SFC scan === >> "%LOG%"
sfc.exe /scannow >> "%LOG%" 2>&1

echo. >> "%LOG%"
echo === CHKDSK online scan === >> "%LOG%"
chkdsk.exe C: /scan >> "%LOG%" 2>&1

echo. >> "%LOG%"
echo === Codex profile/render reset === >> "%LOG%"
if /i "%RUN_CODEX_RESET%"=="1" (
  call "%ROOT%run-codex-elevated-render-reset.cmd" >> "%LOG%" 2>&1
) else (
  echo Skipped by default. Codex profile reset already ran successfully; set RUN_CODEX_RESET=1 to repeat it. >> "%LOG%"
)

echo. >> "%LOG%"
echo === Recent System errors/warnings immediately after repair === >> "%LOG%"
wevtutil qe System /q:"*[System[(Level=1 or Level=2 or Level=3) and TimeCreated[timediff(@SystemTime) <= 3600000]]]" /f:text /c:120 >> "%LOG%" 2>&1

echo. >> "%LOG%"
echo === Recent Application errors/warnings immediately after repair === >> "%LOG%"
wevtutil qe Application /q:"*[System[(Level=1 or Level=2 or Level=3) and TimeCreated[timediff(@SystemTime) <= 3600000]]]" /f:text /c:120 >> "%LOG%" 2>&1

echo. >> "%LOG%"
echo [%date% %time%] System stability repair finished. Restart Windows now. >> "%LOG%"
powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "(Get-Date).ToUniversalTime().ToString('o') | Set-Content -LiteralPath '%ROOT%system-stability-repair-finished-utc.txt' -Encoding ASCII" >> "%LOG%" 2>&1
echo.
echo System stability repair finished.
echo Restart Windows completely now. Log: %LOG%
pause
