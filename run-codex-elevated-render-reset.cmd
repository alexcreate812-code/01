@echo off
setlocal EnableExtensions

set "ROOT=%~dp0"
set "SCRIPT=%ROOT%tools\repair-codex-ui.ps1"
set "LOG=%ROOT%codex-elevated-render-reset.log"

echo [%date% %time%] elevated render reset started > "%LOG%"
echo script=%SCRIPT% >> "%LOG%"

echo [%date% %time%] running profile/cache reset without in-script restart >> "%LOG%"
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%SCRIPT%" -FullProfileReset -NoRestart >> "%LOG%" 2>&1
set "RC=%ERRORLEVEL%"
echo [%date% %time%] repair script exited with code %RC% >> "%LOG%"

echo [%date% %time%] broadcasting environment update >> "%LOG%"
powershell.exe -NoProfile -Command "Add-Type -TypeDefinition 'using System; using System.Runtime.InteropServices; public static class NativeMethods { [DllImport(\"user32.dll\", SetLastError=true, CharSet=CharSet.Auto)] public static extern IntPtr SendMessageTimeout(IntPtr hWnd, uint Msg, UIntPtr wParam, string lParam, uint fuFlags, uint uTimeout, out UIntPtr lpdwResult); }'; $result = [UIntPtr]::Zero; [NativeMethods]::SendMessageTimeout([IntPtr]0xffff, 0x1A, [UIntPtr]::Zero, 'Environment', 2, 3000, [ref]$result) | Out-Null" >> "%LOG%" 2>&1

echo [%date% %time%] launching Codex via AppsFolder >> "%LOG%"
start "" explorer.exe "shell:appsFolder\OpenAI.Codex_2p2nqsd0c76g0!App"

echo [%date% %time%] elevated render reset finished >> "%LOG%"
exit /b %RC%
