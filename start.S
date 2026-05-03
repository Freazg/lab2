@ Лабораторна робота №2. Сас Євгеній, ІО-31
@ Стартовий файл: ініціалізація стеку та виклик основної функції

.syntax unified
.cpu cortex-m4
.thumb

.global vtable
.global __hard_reset__

.type vtable, %object
.type __hard_reset__, %function

@ Таблиця векторів переривань
vtable:
    .word __stack_start       @ [0] початкова адреса вершини стеку
    .word __hard_reset__+1    @ [1] адреса reset handler (+1 = Thumb режим)
.size vtable, .-vtable

@ Reset handler — точка входу після увімкнення
__hard_reset__:
    ldr r0, =__stack_start    @ завантажити адресу кінця RAM
    mov sp, r0                @ ініціалізувати Stack Pointer
    bl lab1                   @ виклик основної функції лабораторної роботи
_loop:
    b _loop                   @ нескінченний цикл після завершення lab1
.size __hard_reset__, .-__hard_reset__
