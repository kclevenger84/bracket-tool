@echo off
title Open Bracket Tool
set "URL=http://127.0.0.1:8094/"

rem Opens the Bracket Tool controls in a window of their own (no tabs, no address bar).
rem If the tool isn't running yet, it is started first in its own black window.

call :running
if not errorlevel 1 goto open

echo Starting the Bracket Tool...
start "Bracket Tool" "%~dp0Start Bracket Tool.bat"
set tries=0
:wait
timeout /t 1 /nobreak >nul
call :running
if not errorlevel 1 goto open
set /a tries+=1
if %tries% lss 20 goto wait
echo.
echo The Bracket Tool didn't start. Look at the black "Bracket Tool" window for the reason.
pause
exit /b 1

:open
rem Microsoft Edge "app" window; if Edge isn't there, the normal browser instead.
set "EDGE="
reg query "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\App Paths\msedge.exe" >nul 2>nul && set "EDGE=1"
reg query "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\App Paths\msedge.exe" >nul 2>nul && set "EDGE=1"
if defined EDGE (
  start "" msedge --app=%URL% --window-size=1400,900
) else (
  start "" "%URL%"
)
exit /b 0

rem Is something answering on the Bracket Tool's port? errorlevel 0 = yes.
:running
powershell -NoProfile -Command "try { Invoke-WebRequest '%URL%' -UseBasicParsing -TimeoutSec 2 | Out-Null; exit 0 } catch { exit 1 }" >nul 2>nul
exit /b %errorlevel%
