@echo off
cd /d "%~dp0"

echo ========================================
echo GIT COMMIT AND PUSH
echo ========================================
echo.

echo [1/3] Adicionando arquivos...
git add -A
echo.

echo [2/3] Criando commit...
git commit -m "Update"
echo.

echo [3/3] Enviando para GitHub...
git push origin main
echo.

echo ========================================
echo OPERACOES CONCLUIDAS
echo ========================================
echo.
git status
echo.
pause
