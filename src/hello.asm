; Практика: Задание 1 — первая программа на NASM (Windows x64)
; Сборка:
;   nasm -f win64 src/hello.asm -o build/hello.o
;   gcc build/hello.o -o build/hello.exe
;   ./build/hello.exe

global main
extern printf

section .text
main:
    push rbp                ; сохраняем базовый указатель предыдущего кадра
    mov rbp, rsp            ; создаём новый кадр стека
    sub rsp, 40             ; теневое пространство (32 байта) + выравнивание стека по 16 байт

    lea rcx, [rel msg]      ; 1-й аргумент printf (Win64 ABI) — адрес строки msg
    xor eax, eax            ; обнуляем eax (0 векторных регистров используется)
    call printf             ; вызов функции printf из библиотеки C

    xor eax, eax            ; код возврата 0 (return 0)
    add rsp, 40             ; освобождаем место в стеке
    pop rbp                 ; восстанавливаем rbp
    ret                     ; возврат в CRT

section .data
msg: db "Hello from assembly!", 0x0A, 0
