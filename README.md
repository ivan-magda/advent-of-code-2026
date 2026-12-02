# Advent of Code 2026

Мои решения [Advent of Code 2026](https://adventofcode.com/2026) на Swift. Каждый день — отдельная исполняемая цель Swift Package Manager.

## Первый день

Заготовка в `Sources/Day01/main.swift` читает стандартный ввод и выводит количество непустых строк. Для проверки запустите:

```sh
printf 'a\nb\n' | swift run Day01
```

Для запуска со своим вводом создайте каталог `inputs/`, сохраните в нём файл `day01.txt` и выполните:

```sh
swift run Day01 < inputs/day01.txt
```

Git игнорирует каталог `inputs/`.

## Следующий день

Создайте `Sources/Day02/main.swift` и добавьте `.executableTarget(name: "Day02")` в список `targets` файла `Package.swift`. Запускайте решение командой `swift run Day02 < inputs/day02.txt`.
