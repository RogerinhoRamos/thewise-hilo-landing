@echo off
title Deploy TheWise HiLo Landing
color 0A

echo ==========================================
echo   DEPLOY LANDING - THEWISE HILO
echo ==========================================
echo.

REM ================================
REM CONFIGURACAO
REM ================================
set REPO_PATH=D:\thewise-hilo-landing
set BRANCH=main

echo Pasta do projeto:
echo %REPO_PATH%
echo.

REM ================================
REM VERIFICA GIT
REM ================================
git --version >nul 2>&1
IF %ERRORLEVEL% NEQ 0 (
    echo [ERRO] Git nao encontrado no sistema.
    pause
    exit /b
)

REM ================================
REM VERIFICA PASTA
REM ================================
IF NOT EXIST "%REPO_PATH%" (
    echo [ERRO] Pasta nao encontrada:
    echo %REPO_PATH%
    pause
    exit /b
)

cd /d "%REPO_PATH%"

echo ==========================================
echo  INICIANDO DEPLOY
echo ==========================================
echo.

REM ================================
REM INICIALIZA GIT SE NECESSARIO
REM ================================
IF NOT EXIST ".git" (
    echo [1/6] Inicializando repositorio Git...
    git init
)

REM ================================
REM ADICIONA ARQUIVOS
REM ================================
echo [2/6] Adicionando arquivos...
git add .

REM ================================
REM COMMIT
REM ================================
echo [3/6] Criando commit...
git commit -m "Atualizacao landing TheWise HiLo"

REM ================================
REM DEFINE BRANCH
REM ================================
echo [4/6] Ajustando branch...
git branch -M %BRANCH%

REM ================================
REM PUSH
REM ================================
echo [5/6] Enviando para GitHub...
git push -u origin %BRANCH%

echo.
echo ==========================================
echo   DEPLOY FINALIZADO
echo ==========================================
echo.

echo Landing publicada com sucesso!
echo.

echo URL esperada:
echo https://rogerinhoramos.github.io/thewise-hilo-landing/
echo.

pause