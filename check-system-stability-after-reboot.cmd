@echo off
setlocal EnableExtensions

set "ROOT=%~dp0"
set "OUT=%ROOT%system-stability-after-reboot-report.txt"
set "LOCAL_STATE=%APPDATA%\Codex\web\Codex\Local State"

echo System stability post-reboot report > "%OUT%"
echo Generated: %date% %time% >> "%OUT%"
echo Computer: %COMPUTERNAME% >> "%OUT%"
echo User: %USERNAME% >> "%OUT%"

echo. >> "%OUT%"
echo === Current repair registry keys === >> "%OUT%"
reg query "HKCU\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize" /v EnableTransparency >> "%OUT%" 2>&1
reg query "HKCU\Software\Microsoft\Windows\CurrentVersion\GameDVR" /v AppCaptureEnabled >> "%OUT%" 2>&1
reg query "HKCU\System\GameConfigStore" /v GameDVR_Enabled >> "%OUT%" 2>&1
reg query "HKCU\Software\Microsoft\GameBar" /v AutoGameModeEnabled >> "%OUT%" 2>&1
reg query "HKCU\Software\Microsoft\GameBar" /v UseNexusForGameBarEnabled >> "%OUT%" 2>&1
reg query "HKCU\Control Panel\Desktop\WindowMetrics" /v MinAnimate >> "%OUT%" 2>&1
reg query "HKCU\Software\Microsoft\Windows\DWM" /v EnableAeroPeek >> "%OUT%" 2>&1
reg query "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v TaskbarAnimations >> "%OUT%" 2>&1
reg query "HKCU\Software\Microsoft\Avalon.Graphics" /v DisableHWAcceleration >> "%OUT%" 2>&1
reg query "HKLM\SOFTWARE\Microsoft\Windows\Dwm" /v OverlayTestMode >> "%OUT%" 2>&1
reg query "HKLM\SYSTEM\CurrentControlSet\Control\GraphicsDrivers" /v HwSchMode >> "%OUT%" 2>&1

echo. >> "%OUT%"
echo === Codex Local State hardware acceleration === >> "%OUT%"
if exist "%LOCAL_STATE%" (
  powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "$p=$env:LOCAL_STATE; try { $j=Get-Content -LiteralPath $p -Raw | ConvertFrom-Json; 'hardware_acceleration_mode_enabled=' + $j.hardware_acceleration_mode_enabled; 'hardware_acceleration_mode_previous=' + $j.hardware_acceleration_mode_previous } catch { 'Could not parse Local State: ' + $_.Exception.Message }" >> "%OUT%" 2>&1
) else (
  echo Local State not found: "%LOCAL_STATE%" >> "%OUT%"
)

echo. >> "%OUT%"
echo === Recent System errors/warnings summary, last 12 hours === >> "%OUT%"
powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "$raw=& wevtutil qe System /q:'*[System[(Level=1 or Level=2 or Level=3) and TimeCreated[timediff(@SystemTime) <= 43200000]]]' /f:xml /c:1000 2>$null; if($raw){[xml]$xml='<Events>'+($raw -join \"`n\")+'</Events>'; $xml.Events.Event | Group-Object { $_.System.Provider.Name + ' | ' + $_.System.EventID.'#text' + ' | L' + $_.System.Level } | Sort-Object Count -Descending | Select-Object -First 30 | Format-Table Count,Name -AutoSize | Out-String -Width 240}else{'No System events returned'}" >> "%OUT%" 2>&1

echo. >> "%OUT%"
echo === Recent Application errors/warnings summary, last 12 hours === >> "%OUT%"
powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "$raw=& wevtutil qe Application /q:'*[System[(Level=1 or Level=2 or Level=3) and TimeCreated[timediff(@SystemTime) <= 43200000]]]' /f:xml /c:1000 2>$null; if($raw){[xml]$xml='<Events>'+($raw -join \"`n\")+'</Events>'; $xml.Events.Event | Group-Object { $_.System.Provider.Name + ' | ' + $_.System.EventID.'#text' + ' | L' + $_.System.Level } | Sort-Object Count -Descending | Select-Object -First 30 | Format-Table Count,Name -AutoSize | Out-String -Width 240}else{'No Application events returned'}" >> "%OUT%" 2>&1

echo. >> "%OUT%"
echo === Recent Application hangs, last 12 hours === >> "%OUT%"
wevtutil qe Application /q:"*[System[Provider[@Name='Application Hang'] and TimeCreated[timediff(@SystemTime) <= 43200000]]]" /f:text /c:30 >> "%OUT%" 2>&1

echo. >> "%OUT%"
echo === Recent CryptoPro CProCtrl errors, last 12 hours === >> "%OUT%"
wevtutil qe System /q:"*[System[Provider[@Name='CProCtrl'] and TimeCreated[timediff(@SystemTime) <= 43200000]]]" /f:text /c:30 >> "%OUT%" 2>&1

echo. >> "%OUT%"
echo === Repair verdict === >> "%OUT%"
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%ROOT%tools\check-system-stability-verdict.ps1" -OutFile "%OUT%" -LocalState "%LOCAL_STATE%" -RepairMarker "%ROOT%system-stability-repair-finished-utc.txt" >> "%OUT%" 2>&1

echo. >> "%OUT%"
echo Report saved: %OUT%
echo Report saved: %OUT% >> "%OUT%"
pause
