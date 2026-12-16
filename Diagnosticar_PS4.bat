@echo off
setlocal
cd /d "%~dp0"
title Diagnostico PS4 Bluetooth - Pygame
py -3.12 "pc\diagnostico_ps4.py"
if errorlevel 1 (
  echo.
  echo Falha. Execute Instalar_Windows.bat e tente novamente.
)
pause
