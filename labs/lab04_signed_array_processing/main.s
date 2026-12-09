.syntax unified
.cpu cortex-m4
.thumb
.global main

.data
values:
    .byte 13, -10, 0, 14, -18, -9, 12, -19, 16

.text
.type main, %function
.thumb_func
main:
    ldr r0, =values
    mov r1, #9
    mov r3, #0
    mov r4, #0

loop:
    ldrsb r2, [r0]
    cmp r2, #0
    beq next_element
    blt handle_negative

    add r4, r4, #1
    b next_element

handle_negative:
    add r3, r3, r2

next_element:
    add r0, r0, #1
    subs r1, r1, #1
    bne loop

    add r3, r3, r4, lsl #3

stop:
    nop
    b stop
.size main, .-main