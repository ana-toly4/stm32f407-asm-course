.syntax unified
.cpu cortex-m4
.thumb
.global main

.data
.balign 4
numbers:
    .word 10, 20, 30, 40, 50
.balign 4
result:
    .space 20

.text
.type main, %function
.thumb_func
main:
    ldr r0, =numbers
    ldr r1, =result

    ldr r2, [r0, #16]
    str r2, [r1, #0]

    ldr r3, [r0, #12]
    str r3, [r1, #4]

    ldr r4, [r0, #8]
    str r4, [r1, #8]

    ldr r5, [r0, #4]
    str r5, [r1, #12]

    ldr r6, [r0, #0]
    str r6, [r1, #16]

stop:
    nop
    b stop
.size main, .-main