@echo off
setlocal enabledelayedexpansion

echo ==============================================
echo Word Cleaner Tool v1.0
echo Author: Qinjiu1 thamne
echo ==============================================
echo.

if "%~1"=="" (
    echo Usage: %0 input_file.txt [output_file.txt]
    echo Example: %0 words.txt cleaned_words.txt
    pause
    exit /b 1
)

set "input_file=%~1"
set "output_file=%~2"

if "%output_file%"=="" (
    set "output_file=cleaned_%~n1.txt"
)

set "words_per_file="
echo Please enter the number of words per output file:
echo - If you want to split 3000 words into files of 500 words each, enter: 500
echo - If you want all words in one file, just press Enter
echo.
set /p "words_per_file=请输入分割单词数量: "

echo.
echo Cleaning words...

powershell -ExecutionPolicy Bypass -File "%~dp0clean_words.ps1" "%input_file%" "%output_file%" "%words_per_file%"

pause