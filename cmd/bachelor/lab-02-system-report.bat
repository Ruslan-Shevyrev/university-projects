@echo off
chcp 65001 >nul
rem Создаёт отчёт о системе в C:\0001 и добавляет содержимое указанного файла.
color f0

if exist C:\0001 goto folder_exists
md C:\0001

set /p "report_name=Введите имя отчёта без расширения: "
set /p "report_title=Введите заголовок отчёта: "
set "report_path=C:\0001\%report_name%.txt"

echo %report_title%>>"%report_path%"
echo Версия Windows>>"%report_path%"
ver>>"%report_path%"
echo Дата>>"%report_path%"
date /t>>"%report_path%"
echo Время>>"%report_path%"
time /t>>"%report_path%"
vol C:>>"%report_path%"

set /p "input_file=Введите путь к исходному файлу: "
type "%input_file%">>"%report_path%"
more < "%report_path%"
goto finish

:folder_exists
echo Папка C:\0001 уже существует.

:finish
pause
