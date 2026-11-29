@echo off
setlocal
chcp 65001 >nul
rem Создаёт ZIP-копию указанной папки через 7-Zip и записывает результат в журналы.
rem После успешного архивирования оставляет пять последних архивов backup_*.zip.

set "source_dir=C:\Date"
set "backup_dir=C:\Temp"
set "seven_zip=C:\Program Files\7-Zip\7z.exe"
set "archives_to_keep=5"
set "log_file=%backup_dir%\log.txt"

if not exist "%source_dir%\." (
    echo Исходная папка не найдена "%source_dir%". 1>&2
    exit /b 1
)
if not exist "%seven_zip%" (
    echo 7-Zip не найден "%seven_zip%". 1>&2
    exit /b 1
)
if not exist "%backup_dir%\." mkdir "%backup_dir%" || exit /b 1

set "archive_started_at="
for /f %%t in ('powershell.exe -NoProfile -Command "Get-Date -Format yyyy-MM-dd_HH-mm-ss-fffffff"') do set "archive_started_at=%%t"
if not defined archive_started_at exit /b 1
set "archive_file=%backup_dir%\backup_%archive_started_at%.zip"

"%seven_zip%" a -tzip "%archive_file%" "%source_dir%"
if errorlevel 1 (
    echo Не удалось создать архив "%archive_file%". 1>&2
    exit /b 1
)

>>"%log_file%" echo %DATE% %TIME% Архив создан "%archive_file%". Начало архивирования %archive_started_at%.
if errorlevel 1 exit /b 1
eventcreate /t INFORMATION /id 1000 /l APPLICATION /so create_arch /d "Архив создан. Начало %archive_started_at%. Окончание %DATE% %TIME%."
if errorlevel 1 exit /b 1
wevtutil epl Application "%backup_dir%\log.evtx" /ow:true
if errorlevel 1 exit /b 1

set "cleanup_failed="
for /f "skip=%archives_to_keep% delims=" %%f in ('dir /b /a:-d /o:-d /t:w "%backup_dir%\backup_*.zip"') do (
    del /f /q "%backup_dir%\%%f"
    if exist "%backup_dir%\%%f" set "cleanup_failed=1"
)
if defined cleanup_failed exit /b 1
exit /b 0
