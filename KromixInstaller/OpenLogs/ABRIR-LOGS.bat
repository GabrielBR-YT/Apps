@echo off
set "LOGDIR=%LOCALAPPDATA%\Kromix Studios\KROMIX ULTIMATE\Logs"
if not exist "%LOGDIR%" (
  echo Ainda nao ha registros. Abra o KROMIX ULTIMATE primeiro.
  pause
  exit /b 0
)
start "" "%LOGDIR%"
