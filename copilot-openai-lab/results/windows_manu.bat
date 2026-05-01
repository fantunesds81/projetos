@echo off
title Manutencao Completa Windows
color 0A

echo ============================================
echo    MANUTENCAO E OTIMIZACAO DO WINDOWS
echo ============================================
echo.

:: Verifica se está rodando como administrador
net session >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERRO] Execute este arquivo como ADMINISTRADOR!
    pause
    exit
)

echo [1/7] Reparando imagem do Windows...
DISM /Online /Cleanup-Image /RestoreHealth

echo.
echo [2/7] Verificando arquivos corrompidos...
sfc /scannow

echo.
echo [3/7] Limpando componentes antigos...
DISM /Online /Cleanup-Image /StartComponentCleanup

echo.
echo [4/7] Limpando arquivos temporarios...
del /q /f /s %temp%\* >nul 2>&1
del /q /f /s C:\Windows\Temp\* >nul 2>&1

echo.
echo [5/7] Limpando cache DNS...
ipconfig /flushdns

echo.
echo [6/7] Resetando Winsock...
netsh winsock reset

echo.
echo [7/7] Otimizando disco...
defrag /O

echo.
echo ============================================
echo   MANUTENCAO CONCLUIDA COM SUCESSO!
echo ============================================
echo Recomenda-se reiniciar o computador.
echo.

pause
shutdown /r /t 30