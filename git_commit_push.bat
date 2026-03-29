@echo off
cd /d "%~dp0"
echo ========================================
echo GIT COMMIT AND PUSH
echo ========================================
echo.

echo [1/3] Adicionando todos os arquivos...
echo Comando: git add .
git add . 2>&1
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
for /f "tokens=1-3 delims=/ " %%a in ('date /t') do set mydate=%%c-%%a-%%b
for /f "tokens=1-2 delims=: " %%a in ('time /t') do set mytime=%%a:%%b
set commit_msg=Update - %mydate% %mytime%
echo Mensagem do commit: %commit_msg%
echo Comando: git commit -m "%commit_msg%"
git commit -m "%commit_msg%" 2>&1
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
