# Windows / Codex Stability Repair Notes

Date: 2026-06-05

## What is confirmed

- Codex profile/cache reset already ran elevated once:
  - `codex-elevated-render-reset.log`
  - `codex-ui-repair-20260605-093646.log`
- Codex `Local State` now has:
  - `hardware_acceleration_mode_enabled=false`
- The rendering defect remained after that reset, so this is not just a Codex profile/cache issue.

## Current evidence

- `system-stability-after-reboot-report.txt` currently shows:
  - HKCU transparency, GameBar capture, Aero Peek, taskbar animation, and WPF hardware acceleration keys are applied.
  - HKLM DWM/HAGS keys are not applied yet.
  - Current verifier result: `VERDICT=FAIL`.
  - Last 1 hour: at least 5000 `CProCtrl / Event ID 256` errors; the verifier output is capped at 5000.
  - Last 12 hours: `Application Hang` for `Codex.exe` and `GameBar.exe`.
- `CProCtrl` is a running CryptoPro kernel driver:
  - `\SystemRoot\system32\DRIVERS\CProCtrl.4.0.0.14.sys`
  - driver file date: 2016-11-13
- `CProCtrl` errors point to CryptoPro CSP checksum validation problems for Windows DLLs:
  - `C:\WINDOWS\system32\sspicli.dll`
  - `C:\WINDOWS\system32\crypt32.dll`
  - `C:\WINDOWS\system32\cryptsp.dll`
  - `C:\WINDOWS\system32\msi.dll`
  - `C:\WINDOWS\system32\schannel.dll`
  - `C:\WINDOWS\system32\wininet.dll`
  - `C:\WINDOWS\system32\certenroll.dll`
  - `C:\WINDOWS\SysWOW64\crypt32.dll`
  - `C:\WINDOWS\SysWOW64\cryptsp.dll`
- The admin repair now refreshes the full Windows DLL checksum set found in the CryptoPro integrity registry, including `certenroll`, `crypt32`, `cryptsp`, `inetcomm`, `kerberos`, `msi`, `rastls`, `schannel`, `sspicli`, and `wininet` in both `system32` and `SysWOW64`.

## Repair entrypoint

Run this file from the project folder:

```bat
C:\Users\1\Desktop\claude\FIX-WINDOWS-STABILITY-ADMIN.cmd
```

It calls:

```bat
C:\Users\1\Desktop\claude\run-system-stability-repair-admin.cmd
```

The script requests UAC if it is not elevated. If the current Codex sandbox starts it, Windows blocks the admin part because the sandbox token is not an administrator token. That is expected.

## What the admin repair does

- Logs basic system state, drivers, and recent Windows errors.
- Kills GameBar overlay processes if they are running.
- Disables transparency, GameBar/GameDVR capture, Aero Peek, taskbar animations, and WPF hardware acceleration for the current user.
- Sets user-level software rendering environment variables for Electron/ANGLE/OpenGL/Qt apps.
- Disables DWM Multi-Plane Overlay:
  - `HKLM\SOFTWARE\Microsoft\Windows\Dwm\OverlayTestMode=5`
- Disables Hardware Accelerated GPU Scheduling:
  - `HKLM\SYSTEM\CurrentControlSet\Control\GraphicsDrivers\HwSchMode=1`
- Logs `CProCtrl` driver status and runs CryptoPro checksum registration repair with `cpverify.exe -addreg` for the full Windows DLL integrity set controlled by CryptoPro.
- Runs:
  - `dism.exe /Online /Cleanup-Image /RestoreHealth`
  - `sfc.exe /scannow`
  - `chkdsk.exe C: /scan`
- Does not close Codex again by default. The profile/render reset already ran successfully; set `RUN_CODEX_RESET=1` before launching the script only if a repeated Codex reset is needed.

After the repair finishes, restart Windows fully.

## Post-restart check

After Windows restarts, run:

```bat
C:\Users\1\Desktop\claude\CHECK-AFTER-RESTART.cmd
```

It writes:

```text
C:\Users\1\Desktop\claude\system-stability-after-reboot-report.txt
```

The report checks:

- DWM/HAGS/GameBar/Transparency registry keys.
- Codex hardware acceleration flag.
- New `CProCtrl` / CryptoPro errors after the admin repair marker, or the last 1 hour if no repair marker exists.
- New `Application Hang` and `Application Error` events after the admin repair marker, or the last 1 hour if no repair marker exists.
- Current System and Application warning/error summary.

## Rollback

To rollback only the DWM/MPO fix:

```bat
C:\Users\1\Desktop\claude\undo-windows-dwm-mpo-fix.cmd
```

Restart Windows after rollback too.
