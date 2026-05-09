@echo off
title Deploy TheWise HiLo Landing
color 0A

REM ==========================================
REM CONFIG
REM ==========================================
set REPO_PATH=D:\thewise-hilo-landing
set BRANCH=main

cd /d "%REPO_PATH%"

cls
echo ==========================================
echo     THEWISE HILO - DEPLOY GITHUB
echo ==========================================
echo.

REM ==========================================
REM VERIFICA GIT
REM ==========================================
git --version >nul 2>&1
IF %ERRORLEVEL% NEQ 0 (
    echo [ERRO] Git nao encontrado.
    pause
    exit /b
)

REM ==========================================
REM INICIA GIT SE NECESSARIO
REM ==========================================
IF NOT EXIST ".git" (
    echo [1/8] Inicializando repositorio Git...
    git init
)

REM ==========================================
REM VERIFICA ORIGIN
REM ==========================================
git remote get-url origin >nul 2>&1

IF %ERRORLEVEL% NEQ 0 (
    echo.
    echo ==========================================
    echo PRIMEIRA CONFIGURACAO
    echo ==========================================
    echo.
    set /p REPO_URL=Cole a URL do repositorio GitHub: 

    git remote add origin %REPO_URL%
)

REM ==========================================
REM STATUS
REM ==========================================
echo.
echo ==========================================
echo ARQUIVOS ALTERADOS
echo ==========================================
git status

echo.
echo ==========================================
echo DESCRICAO DO COMMIT
echo ==========================================
echo.
echo Exemplos:
echo - Ajuste visual landing
echo - Nova secao de beneficios
echo - Atualizacao CTA WhatsApp
echo - Melhorias mobile
echo.

set /p COMMIT_MSG=Digite a descricao do commit: 

IF "%COMMIT_MSG%"=="" (
    set COMMIT_MSG=Atualizacao landing TheWise HiLo
)

REM ==========================================
REM ADD
REM ==========================================
echo.
echo [2/8] Adicionando arquivos...
git add .

REM ==========================================
REM COMMIT
REM ==========================================
echo.
echo [3/8] Criando commit...
git commit -m "%COMMIT_MSG%"

REM ==========================================
REM BRANCH
REM ==========================================
echo.
echo [4/8] Ajustando branch...
git branch -M %BRANCH%

REM ==========================================
REM PUSH
REM ==========================================
echo.
echo [5/8] Enviando para GitHub...
git push -u origin %BRANCH%

echo.
echo ==========================================
echo        DEPLOY FINALIZADO
echo ==========================================
echo.

echo URL GitHub Pages:
echo.
echo https://rogerinhoramos.github.io/thewise-hilo-landing/
echo.

pause