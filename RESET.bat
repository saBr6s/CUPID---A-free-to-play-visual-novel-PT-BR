@echo off
title RESET TOTAL E LIMPEZA DE CACHE - CupidVN
echo ======================================================
echo    ESTE FICHEIRO VAI APAGAR TODOS OS SAVES E CACHE
echo    PARA FORCAR A TRADUCAO A FUNCIONAR 100%%
echo ======================================================
echo.

:: 1. Define o ID da pasta de persistência (conforme o teu options.rpy)
set SAVE_DIR=Cupid-1422075367

:: 2. Apaga os ficheiros compilados que causam o bug das falas em Inglês
echo [1/3] A limpar ficheiros compilados locais (.rpyc)...
del /s /f /q "game\*.rpyc"

:: 3. Apaga a pasta de persistência no AppData (O "Cerne" do problema)
echo [2/3] A apagar dados persistentes e saves no AppData...
if exist "%APPDATA%\RenPy\%SAVE_DIR%" (
    rd /s /q "%APPDATA%\RenPy\%SAVE_DIR%"
)

:: 4. Limpa o cache de renderização que a Steam mantém
echo [3/3] A limpar cache de sistema...
if exist "%LOCALAPPDATA%\RenPy\%SAVE_DIR%" (
    rd /s /q "%LOCALAPPDATA%\RenPy\%SAVE_DIR%"
)

echo.
echo ======================================================
echo   LIMPEZA CONCLUIDA!
echo   AVISO: Desativa a "Nuvem Steam" (Steam Cloud) antes
echo   de abrir o jogo, ou a Steam vai repor o lixo antigo.
echo ======================================================
echo.
pause