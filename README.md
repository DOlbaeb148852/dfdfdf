# Пара 3 — Основы языка ассемблера x86/x64 (NASM)

Материалы для практики и домашнего задания: первая программа на NASM, дизассемблирование C-кода (`objdump`) и программа сложения двух чисел из `.data` с полным разбором команд.

## Структура репозитория

```text
arch-lab-03/
├── README.md
├── Makefile
├── .gitignore
├── docs/
│   └── sum_breakdown.md   # Табличный разбор каждой команды sum.asm
└── src/
    ├── hello.asm          # Практика: первая программа на NASM
    ├── max.c              # Практика: исходник для objdump
    └── sum.asm            # ДЗ: сумма двух чисел из section .data + комментарии
```

## Сборка и запуск

По умолчанию `Makefile` настроен на `win64` (Windows x64, как в материалах пары):

```bash
make all       # сборка hello.exe, sum.exe и max.o
make run       # запуск hello и sum
make disasm    # дизассемблирование hello.o и max.o (Intel-синтаксис)
```

Ручная сборка:

```bash
nasm -f win64 src/hello.asm -o build/hello.o
gcc build/hello.o -o build/hello.exe
./build/hello.exe

nasm -f win64 src/sum.asm -o build/sum.o
gcc build/sum.o -o build/sum.exe
./build/sum.exe

gcc -c -O2 src/max.c -o build/max.o
objdump -d -M intel build/max.o
```

Ожидаемый вывод:
- `hello.exe` → `Hello from assembly!`
- `sum.exe` → `Sum: 17 + 25 = 42`

## Публикация в GitHub

```bash
git init
git add .
git commit -m "feat: add lab 03 NASM hello, max disassembly, and sum homework"
git branch -M main
git remote add origin <URL_ВАШЕГО_РЕПОЗИТОРИЯ>
git push -u origin main
```
