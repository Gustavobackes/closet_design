@echo off
setlocal enabledelayedexpansion
cd /d "%~dp0"

echo ========================================
echo GIT COMMIT AND PUSH
echo ========================================
echo.

echo [1/3] Adicionando arquivos...
git add -A 2>&1
if !errorlevel! neq 0 (
    echo.
    echo [ERRO] Falha no git add
    echo Codigo de erro: !errorlevel!
    echo.
    echo === LOG DE ERRO ===
    git status
    echo.
    pause
    exit /b 1
)
echo [OK] Arquivos adicionados
echo.

echo [2/3] Criando commit...
git commit -m "Update" 2>&1
set commit_error=!errorlevel!
if !commit_error! neq 0 (
    echo.
    echo [AVISO] Commit nao criado - Codigo: !commit_error!
    echo Possivel causa: nao ha mudancas para commitar
    echo.
    echo === STATUS DO REPOSITORIO ===
    git status
    echo.
) else (
    echo [OK] Commit criado
)
echo.

echo [3/3] Enviando para GitHub...
git push origin main 2>&1
if !errorlevel! neq 0 (
    echo.
    echo ========================================
    echo [ERRO] FALHA NO PUSH
    echo ========================================
    echo Codigo de erro: !errorlevel!
    echo.
    echo === INFORMACOES DE DEBUG ===
    echo.
    echo Remote configurado:
    git remote -v
    echo.
    echo Branch atual:
    git branch
    echo.
    echo Status do repositorio:
    git status
    echo.
    echo Ultimos commits:
    git log --oneline -5
    echo.
    echo ========================================
    pause
    exit /b 1
)
echo [OK] Push enviado com sucesso
echo.

echo ========================================
echo OPERACOES CONCLUIDAS COM SUCESSO
echo ========================================
echo.
git status
echo.
pause
