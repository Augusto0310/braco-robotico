@echo off
setlocal
cd /d "%~dp0"
title Braco Robotico V4 + Esteira - Arduino UNO + PS4
py -3.12 --version >nul 2>&1
if errorlevel 1 (
  echo ERRO: Python 3.12 nao encontrado.
  echo Digite no CMD: py install 3.12
  pause
  exit /b 1
)
if not exist "pc\app.py" (
  echo ERRO: nao foi encontrado pc\app.py.
  echo Extraia o ZIP COMPLETO e rode este BAT dentro da pasta do projeto.
  pause
  exit /b 1
)
py -3.12 -c "import pygame, serial, tkinter" >nul 2>&1
if errorlevel 1 (
  echo Bibliotecas nao instaladas. Rode Instalar_Windows.bat primeiro.
  pause
  exit /b 1
)
py -3.12 "pc\app.py"
if errorlevel 1 (
  echo.
  echo Falha ao executar interface. Copie o erro acima para diagnostico.
  pause
  exit /b 1
)
