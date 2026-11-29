@echo off
setlocal
chcp 65001 >nul
title REMOVER - KROMIX ULTIMATE
set "DEST=%LOCALAPPDATA%\Programs\Kromix Studios\KROMIX ULTIMATE"
choice /M "Remover os arquivos instalados do KROMIX ULTIMATE"
if errorlevel 2 exit /b 0
powershell -NoProfile -ExecutionPolicy Bypass -Command "$p=[Environment]::GetFolderPath('Programs')+'\KROMIX ULTIMATE.lnk'; Remove-Item -LiteralPath $p -Force -ErrorAction SilentlyContinue; $d=[Environment]::GetFolderPath('Desktop')+'\KROMIX ULTIMATE.lnk'; Remove-Item -LiteralPath $d -Force -ErrorAction SilentlyContinue; Remove-ItemProperty -Path 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Run' -Name 'KROMIX ULTIMATE' -ErrorAction SilentlyContinue"
if exist "%DEST%" rmdir /s /q "%DEST%"
echo Arquivos e atalhos removidos. Preferencias e logs do usuario foram mantidos.
pause
