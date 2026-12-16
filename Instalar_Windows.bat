@echo off
setlocal
cd /d "%~dp0"
title Instalar Braco Robotico V4 + Esteira - Python 3.12
echo ==============================================
echo   BRACO ROBOTICO V4 + ESTEIRA - DEPENDENCIAS PYTHON
 echo ==============================================
py -3.12 --version >nul 2>&1
if errorlevel 1 (
  echo.
  echo ERRO: Python 3.12 nao encontrado.
  echo Instale com: py install 3.12
  echo Confira com: py -0p
  pause
  exit /b 1
)
py -3.12 --version
py -3.12 -m pip install --upgrade pip
if errorlevel 1 goto ERRO
py -3.12 -m pip install --only-binary=:all: -r requirements.txt
if errorlevel 1 goto ERRO
py -3.12 -c "import pygame, serial, tkinter; print('Bibliotecas OK')"
if errorlevel 1 goto ERRO
echo.
echo Instalacao concluida. Abra Executar_Windows.bat.
pause
exit /b 0
:ERRO
echo.
echo Falha na instalacao. Confirme versao Python 3.12 e conexao com a Internet.
pause
exit /b 1
