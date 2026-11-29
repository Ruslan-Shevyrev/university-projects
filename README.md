# Учебные проекты

Командные файлы Windows и проекты xStarter.

## Бакалавриат

Откройте командную строку Windows (`cmd.exe`), перейдите в папку `cmd\bachelor` и запустите нужный файл, например `lab-03-1-list-files-by-mask.bat`.

| Скрипт | Назначение |
| --- | --- |
| [`lab-02-system-report.bat`](cmd/bachelor/lab-02-system-report.bat) | Создаёт системный отчёт и добавляет содержимое указанного файла. |
| [`lab-03-1-list-files-by-mask.bat`](cmd/bachelor/lab-03-1-list-files-by-mask.bat) | Собирает список файлов `.txt` и `.ini` по маскам. |
| [`lab-03-2-list-files-multiline-if.bat`](cmd/bachelor/lab-03-2-list-files-multiline-if.bat) | Собирает тот же список с помощью многострочного условия. |
| [`lab-03-3-list-files-single-line-if.bat`](cmd/bachelor/lab-03-3-list-files-single-line-if.bat) | Собирает тот же список с помощью однострочного условия. |

## Магистратура

Запускайте `.cmd` из командной строки Windows, а `.xstk` открывайте в xStarter. Перед запуском проверьте пути в настройках: в проектах указаны папки и диски исходного компьютера.

| Файл | Назначение |
| --- | --- |
| [`task-01-create-backup.cmd`](cmd/master/task-01-create-backup.cmd) | Архивирует `C:\Date` в `C:\Temp`, пишет журналы и оставляет пять последних архивов `backup_*.zip`. |
| [`task-02-1-create-backup.xstk`](cmd/master/task-02-1-create-backup.xstk) | Создаёт ZIP-архив и пишет событие в журнал приложений Windows. |
| [`task-02-2-create-and-prune-backups.xstk`](cmd/master/task-02-2-create-and-prune-backups.xstk) | Создаёт ZIP-архив, удаляет старые копии и записывает результат в журнал. |
| [`task-03-search-log.xstk`](cmd/master/task-03-search-log.xstk) | Ищет текст в журнале и сохраняет совпавшие строки. |
| [`task-03-1-search-log-by-date-and-text.xstk`](cmd/master/task-03-1-search-log-by-date-and-text.xstk) | Запрашивает дату и текст, ищет совпадения в журнале и сохраняет результаты в файл. |
| [`task-04-disk-and-service-status.xstk`](cmd/master/task-04-disk-and-service-status.xstk) | Показывает объём и долю свободного места на дисках, а также состояние служб Windows. |

Для задания 1 нужны 7-Zip, PowerShell и права на запись в папку назначения, создание события и экспорт журнала приложений. Путь к 7-Zip и папки заданы в начале файла.

В задаче 4 обе пары строк отчёта подписаны `C:`. При настройке проекта в xStarter сверьте вторую подпись с диском, указанным во втором действии получения сведений о диске.
