@echo off
setlocal EnableExtensions EnableDelayedExpansion

set "ROOT=%~dp0"
set "PORTABLE=%ROOT%.codex-portable"
set "SECRETS=%ROOT%.codex-secrets"
set "USER_CODEX=%USERPROFILE%\.codex"
set "LOG=%ROOT%clean-reset-codex-profile.log"

for /f "tokens=1-6 delims=/:. " %%a in ("%date% %time%") do set "STAMP=%%c%%b%%a-%%d%%e%%f"
set "STAMP=%STAMP: =0%"
set "BACKUP=%ROOT%.codex-portable_broken_%STAMP%"

echo [%date% %time%] Clean Codex profile reset started>"%LOG%"
echo ROOT=%ROOT%>>"%LOG%"
echo PORTABLE=%PORTABLE%>>"%LOG%"
echo SECRETS=%SECRETS%>>"%LOG%"
echo USER_CODEX=%USER_CODEX%>>"%LOG%"
echo BACKUP=%BACKUP%>>"%LOG%"

echo.
echo This will reset the active Codex portable profile.
echo Project files will NOT be touched.
echo Secrets folder will NOT be touched:
echo   %SECRETS%
echo.
echo Close Codex completely before continuing.
echo.
pause

echo Stopping stale CLI helper processes...>>"%LOG%"
for %%p in (node.exe npm.exe npx.exe git.exe vercel.exe) do (
  taskkill /IM %%p /F /T >>"%LOG%" 2>&1
)

if exist "%PORTABLE%\" (
  echo Renaming active portable profile to backup...>>"%LOG%"
  ren "%PORTABLE%" ".codex-portable_broken_%STAMP%" >>"%LOG%" 2>&1
  if errorlevel 1 (
    echo ERROR: failed to rename %PORTABLE% to %BACKUP%>>"%LOG%"
    echo.
    echo FAILED: could not rename active profile.
    echo Check:
    echo   %LOG%
    echo.
    pause
    exit /b 1
  )
) else (
  echo Active portable profile was not found; nothing to rename.>>"%LOG%"
)

if not exist "%SECRETS%\" (
  echo WARNING: secrets folder was not found: %SECRETS%>>"%LOG%"
) else (
  echo Secrets folder preserved.>>"%LOG%"
)

echo Applying Codex Windows sandbox workaround: sandbox = "unelevated"...>>"%LOG%"
set "PS1=%TEMP%\codex-set-unelevated-sandbox.ps1"
>"%PS1%" echo $ErrorActionPreference = 'Stop'
>>"%PS1%" echo $codexDir = Join-Path $env:USERPROFILE '.codex'
>>"%PS1%" echo $config = Join-Path $codexDir 'config.toml'
>>"%PS1%" echo New-Item -ItemType Directory -Force -Path $codexDir ^| Out-Null
>>"%PS1%" echo if (Test-Path $config) { Copy-Item $config "$config.backup.%STAMP%" -Force }
>>"%PS1%" echo $text = if (Test-Path $config) { Get-Content $config -Raw } else { '' }
>>"%PS1%" echo $text = [regex]::Replace($text, '(?ms)^\[windows\]\s*.*?(?=^\[[^\]]+\]\s*|\z)', '').TrimEnd()
>>"%PS1%" echo if ($text.Length -gt 0) { $text += "`r`n`r`n" }
>>"%PS1%" echo $text += "[windows]`r`nsandbox = `"unelevated`"`r`n"
>>"%PS1%" echo Set-Content -Path $config -Value $text -Encoding UTF8
powershell -NoProfile -ExecutionPolicy Bypass -File "%PS1%" >>"%LOG%" 2>&1
if errorlevel 1 (
  echo ERROR: failed to write %USER_CODEX%\config.toml workaround>>"%LOG%"
  echo.
  echo FAILED: could not write Codex config workaround.
  echo Check:
  echo   %LOG%
  echo.
  pause
  exit /b 1
)
del /Q "%PS1%" >>"%LOG%" 2>&1

echo [%date% %time%] Clean Codex profile reset finished.>>"%LOG%"
echo.
echo DONE.
echo Start Codex again. It should create a fresh .codex-portable profile
echo and use the unelevated Windows sandbox workaround.
echo.
echo Backup:
echo   %BACKUP%
echo.
echo Log:
echo   %LOG%
echo.
pause
exit /b 0
