# Учебные проекты

Командные файлы Windows, проекты xStarter, программы на Pascal и Delphi и учебный веб-справочник.

## CMD

### Бакалавриат

Откройте командную строку Windows (`cmd.exe`), перейдите в папку `cmd\bachelor` и запустите нужный файл, например `lab-03-1-list-files-by-mask.bat`.

| Скрипт | Назначение |
| --- | --- |
| [`lab-02-system-report.bat`](cmd/bachelor/lab-02-system-report.bat) | Создаёт системный отчёт и добавляет содержимое указанного файла. |
| [`lab-03-1-list-files-by-mask.bat`](cmd/bachelor/lab-03-1-list-files-by-mask.bat) | Собирает список файлов `.txt` и `.ini` по маскам. |
| [`lab-03-2-list-files-multiline-if.bat`](cmd/bachelor/lab-03-2-list-files-multiline-if.bat) | Собирает тот же список с помощью многострочного условия. |
| [`lab-03-3-list-files-single-line-if.bat`](cmd/bachelor/lab-03-3-list-files-single-line-if.bat) | Собирает тот же список с помощью однострочного условия. |

### Магистратура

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

## Pascal

Открывайте файлы `.pas` как отдельные программы. Для графического задания 8 нужен модуль `GraphABC` из PascalABC.NET.

| Файл | Назначение |
| --- | --- |
| [`task-01-sum-values-below-three.pas`](pascal/task-01-sum-values-below-three.pas) | Заполняет матрицу случайными числами и суммирует элементы меньше трёх. |
| [`task-02-count-digits.pas`](pascal/task-02-count-digits.pas) | Считает цифры целого числа. |
| [`task-03-mask-odd-matrix-values.pas`](pascal/task-03-mask-odd-matrix-values.pas) | Показывает случайную матрицу с нечётными элементами, заменёнными нулями, и исходную матрицу. |
| [`task-04-evaluate-trig-expression.pas`](pascal/task-04-evaluate-trig-expression.pas) | Вычисляет `sin(x) - 2·cos²(x)` для заданного `x` в радианах. |
| [`task-05-count-nines.pas`](pascal/task-05-count-nines.pas) | Считает девятки в записи целого числа. |
| [`task-06-select-neuron-functions.pas`](pascal/task-06-select-neuron-functions.pas) | Подбирает функции для трёх входных значений, чтобы приблизить сумму к заданному числу. |
| [`task-07-trapezoid-integration.pas`](pascal/task-07-trapezoid-integration.pas) | Приближённо интегрирует `sin(x)` на отрезке от −2 до 2 методом трапеций. |
| [`task-08-tv-static-animation.pas`](pascal/task-08-tv-static-animation.pas) | Рисует телевизор и анимирует помехи на экране. |

### Методы оптимизации

Лабораторные в `pascal/optimisation-methods` запускаются как отдельные консольные программы. Функции и границы заданы в коде.

| Файл | Назначение |
| --- | --- |
| [`lab-01-find-minimizers.pas`](pascal/optimisation-methods/lab-01-find-minimizers.pas) | Находит все точки глобального минимума кубической функции на `[-2, 2]`, сравнивая границы и стационарные точки. |
| [`lab-02-find-minimum-value.pas`](pascal/optimisation-methods/lab-02-find-minimum-value.pas) | Вычисляет минимальное значение той же функции на `[-2, 2]`. |
| [`lab-03-grid-search-minimum.pas`](pascal/optimisation-methods/lab-03-grid-search-minimum.pas) | Приближённо находит минимум `x⁴ + exp(−x)` на `[0, 1]` перебором с шагом `0.00001`. |

## Delphi

Открывайте файлы `.dpr` как отдельные проекты в Delphi.

| Проект | Назначение |
| --- | --- |
| [Access Table Viewer](delphi/access-table-viewer/AccessTableViewer.dpr) | Показывает данные из файла Microsoft Access в таблице. Собирайте под Win32 для Jet 4.0 и положите `SampleDatabase.mdb` рядом с `.exe`. |
| [Expression Tokenizer](delphi/expression-tokenizer/ExpressionTokenizer.dpr) | Проверяет синтаксис арифметического выражения и выводит числа, операции и скобки по отдельности. |
| [Shape Drawing](delphi/object-oriented-programming/shape-drawing/ShapeDrawing.dpr) | Рисует квадрат, круг или эллипс. Позволяет менять размер фигуры и тип контура. |
| [WinAPI Circle Demo](delphi/object-oriented-programming/winapi-circle-demo/WinApiCircleDemo.dpr) | Рисует круг средствами Win32 и увеличивает его при нажатии кнопки `+`. |
| [Question Answer](delphi/question-answer/QuestionAnswer.dpr) | Отвечает «Да» или «Нет», а на вопросы, начинающиеся со слова «сколько», выдаёт случайное число от 0 до 99. |

## Системы робототехнических устройств

Учебный веб-справочник, созданный как курсовой проект по дисциплине «Разработка информационных ресурсов». В нём собраны материалы по истории робототехники, биографии учёных и изобретателей и обзоры платформ LEGO Mindstorms, Arduino, Fischertechnik, Xiaomi MiTu, ROBOTIS BIOLOID и VEX.

Справочник написан на HTML и CSS. Для локального просмотра откройте [index.html](digital-guide/robotic-systems/index.html) в браузере из скачанного репозитория.

## LEGO Mindstorms NXT и EV3

В папке [nxt-ev3-robots](nxt-ev3-robots) восемь программ NXT (`.rbt`) и один проект EV3 (`.ev3`). Среди проектов NXT есть робот для сумо, лабиринт, роботизированная рука с вариантом для Bluetooth и управление освещением. Проект [Santa Rudolph](nxt-ev3-robots/santa-rudolph.ev3) управляет моторами и воспроизводит звук.

Открывайте `.rbt` в LEGO Mindstorms NXT Software, а `.ev3` — в EV3 Lab.

## Author

<a href="https://github.com/Ruslan-Shevyrev">
	<img src="https://github.com/Ruslan-Shevyrev/ruslan-shevyrev/blob/main/logo/ruslan-shevyrev-logo-signature-transparent.svg" width="260" alt="Ruslan Shevyrev on GitHub">
</a>