@echo off
echo Compilando jogo de xadrez...

REM Criar pasta bin se nao existir
if not exist bin mkdir bin

REM Compilar todos os arquivos Java
javac -encoding UTF-8 -d bin -sourcepath src src/main/App.java src/controller/*.java src/model/*.java src/view/*.java src/ai/*.java src/network/*.java

if %errorlevel% == 0 (
    echo.
    echo Compilacao realizada com sucesso!
    echo.
    echo Para executar o jogo, digite: run.bat
    echo Ou execute: java -cp bin main.App
) else (
    echo.
    echo Erro na compilacao!
)

pause