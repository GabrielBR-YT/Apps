@echo off
setlocal EnableExtensions
chcp 65001 >nul
title INSTALADOR - KROMIX ULTIMATE 1.7
color 0B
set "SOURCE=%~dp0KROMIX-ULTIMATE-EXE"
set "DEST=%LOCALAPPDATA%\Programs\Kromix Studios\KROMIX ULTIMATE"
set "EXE=%DEST%\KROMIX ULTIMATE.exe"
if not exist "%SOURCE%\KROMIX ULTIMATE.exe" (
  echo O EXE publicado nao foi encontrado.
  echo Primeiro execute PUBLICAR-EXE.bat e tente novamente.
  pause
  exit /b 1
)
echo Instalando KROMIX ULTIMATE no perfil do usuario...
if not exist "%DEST%" mkdir "%DEST%"
robocopy "%SOURCE%" "%DEST%" /E /COPY:DAT /DCOPY:DAT /R:2 /W:1 >nul
if errorlevel 8 (
  echo Falha ao copiar os arquivos. Codigo Robocopy: %errorlevel%
  pause
  exit /b 1
)
powershell -NoProfile -ExecutionPolicy Bypass -Command "$w=New-Object -ComObject WScript.Shell; $s=$w.CreateShortcut([Environment]::GetFolderPath('Programs')+'\KROMIX ULTIMATE.lnk'); $s.TargetPath='%EXE%'; $s.WorkingDirectory='%DEST%'; $s.IconLocation='%EXE%,0'; $s.Save(); $d=$w.CreateShortcut([Environment]::GetFolderPath('Desktop')+'\KROMIX ULTIMATE.lnk'); $d.TargetPath='%EXE%'; $d.WorkingDirectory='%DEST%'; $d.IconLocation='%EXE%,0'; $d.Save()"
if errorlevel 1 (
  echo Aplicativo instalado, mas nao foi possivel criar todos os atalhos.
) else (
  echo Atalhos criados no Menu Iniciar e na Area de Trabalho.
)
echo.
echo Instalacao concluida:
echo %DEST%
choice /M "Deseja abrir o KROMIX ULTIMATE agora"
if errorlevel 2 goto end
start "" "%EXE%"
:end
echo.
pause
