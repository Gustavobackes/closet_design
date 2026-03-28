@echo off
cd /d "%~dp0"
echo Adicionando todos os arquivos...
git add .
if %errorlevel% neq 0 (
    echo Erro ao executar git add!
    pause
    exit /b 1
)

echo Criando commit...
for /f "tokens=1-3 delims=/ " %%a in ('date /t') do set mydate=%%c-%%a-%%b
for /f "tokens=1-2 delims=: " %%a in ('time /t') do set mytime=%%a:%%b
set commit_msg=Update - %mydate% %mytime%
git commit -m "%commit_msg%"
if %errorlevel% neq 0 (
    echo Nenhum commit criado (possivelmente nao ha mudancas).
)

echo Enviando para o GitHub...
git push origin main
if %errorlevel% neq 0 (
    echo Erro ao executar git push!
    pause
    exit /b 1
)

echo.
echo Todas as operacoes concluidas com sucesso!
pause
