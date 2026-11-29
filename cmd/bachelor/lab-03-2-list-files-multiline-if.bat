@echo off
setlocal
chcp 65001 >nul
rem Дописывает список файлов .txt и .ini из указанной папки в C:\file-list.txt.
rem Проверяет расширения файлов многострочным условием if / else if.
color f0

set "folder_path="
set /p "folder_path=Введите путь к папке: "
if not defined folder_path goto invalid_folder
set "folder_path=%folder_path:"=%"

pushd "%folder_path%" 2>nul || goto invalid_folder
set "report_path=C:\file-list.txt"

(
    echo Список файлов .txt и .ini в папке "%CD%"
    for %%f in (*) do if /i "%%~xf"==".txt" (
        echo(%%~nxf
    ) else if /i "%%~xf"==".ini" (
        echo(%%~nxf
    )
    echo(
) >> "%report_path%" || goto report_error

popd
echo Список сохранён в "%report_path%".
pause
exit /b 0

:invalid_folder
echo Не удалось открыть папку. Проверьте указанный путь.
pause
exit /b 1

:report_error
popd
echo Не удалось записать список в "%report_path%".
pause
exit /b 1
