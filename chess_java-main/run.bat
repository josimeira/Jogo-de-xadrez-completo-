@echo off
echo Iniciando jogo de xadrez...

REM Verificar se a pasta bin existe
if not exist bin (
    echo Pasta bin nao encontrada!
    echo Execute primeiro: compile.bat
    pause
    exit
)

REM Executar o jogo
java -cp bin main.App

if %errorlevel% != 0 (
    echo.
    echo Erro ao executar o jogo!
    echo Certifique-se de que o Java esta instalado e o projeto foi compilado.
)

pause