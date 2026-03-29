@echo off
cd /d "%~dp0"
echo ========================================
echo GIT COMMIT AND PUSH
echo ========================================
echo.

echo [1/3] Adicionando todos os arquivos...
echo Comando: git add --all
git add --all 2>&1
if %errorlevel% neq 0 (
    echo.
    echo [ERRO] Falha ao executar git add!
    echo Codigo de erro: %errorlevel%
    echo.
    git status
    pause
    exit /b 1
)
echo [OK] Arquivos adicionados com sucesso!
echo.

echo [2/3] Criando commit...
echo Comando: git commit -m "Update"
git commit -m "Update" 2>&1
if %errorlevel% neq 0 (
    echo.
    echo [AVISO] Nenhum commit criado (possivelmente nao ha mudancas para commitar).
    echo Verificando status do repositorio:
    git status
    echo.
) else (
    echo [OK] Commit criado com sucesso!
)
echo.

echo [3/3] Enviando para o GitHub...
echo Comando: git push origin main
git push origin main 2>&1
if %errorlevel% neq 0 (
    echo.
    echo [ERRO] Falha ao executar git push!
    echo Codigo de erro: %errorlevel%
    echo.
    echo Verificando conexao com remote:
    git remote -v
    echo.
    echo Verificando status do repositorio:
    git status
    echo.
    pause
    exit /b 1
)
echo [OK] Push enviado com sucesso!
echo.

echo ========================================
echo TODAS AS OPERACOES CONCLUIDAS COM SUCESSO!
echo ========================================
pause
