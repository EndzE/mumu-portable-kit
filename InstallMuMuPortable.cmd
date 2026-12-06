@echo off
setlocal EnableExtensions
cd /d "%~dp0"

net session >nul 2>&1
if errorlevel 1 (
  echo Requesting Administrator rights...
  set "SELF=%~f0"
  set "ARGS=%*"
  powershell -NoProfile -Command "$p=@{FilePath=$env:SELF;Verb='RunAs'};if($env:ARGS){$p.ArgumentList=$env:ARGS};Start-Process @p"
  exit /b
)

powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0InstallMuMuPortable.ps1" %*
if errorlevel 1 (
  echo.
  echo Something went wrong - see messages above.
  pause
)
