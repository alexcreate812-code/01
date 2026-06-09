@echo off
setlocal EnableExtensions

cd /d "%~dp0"
call "%~dp0check-system-stability-after-reboot.cmd"
