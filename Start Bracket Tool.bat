@echo off
title Bracket Tool
cd /d "%~dp0"

rem Portable: if node.exe has been copied into this folder, use it (nothing to install).
if exist "%~dp0node.exe" (
  "%~dp0node.exe" bracket-tool-server.js
  pause
  exit /b
)

rem Otherwise use Node.js installed on this computer.
where node >nul 2>nul
if errorlevel 1 (
  echo Node.js was not found.
  echo.
  echo Either copy node.exe into this folder ^(see README.txt, Setup step 2^),
  echo or install Node.js from https://nodejs.org and run this again.
  pause
  exit /b 1
)
node bracket-tool-server.js
pause
