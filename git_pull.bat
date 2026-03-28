@echo off
cd /d "%~dp0"
echo Executando git pull origin main...
git pull origin main
if %errorlevel% neq 0 (
    echo.
    echo Erro ao executar git pull!
    pause
    exit /b 1
)
echo.
echo Git pull executado com sucesso!
pause
