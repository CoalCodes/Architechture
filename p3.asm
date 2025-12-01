.data
arr:      .word 10, 11, -3, -10, 50
target:   .word -10
size:     .word 5
found:    .asciiz "Number found at index: "
lost:     .asciiz "Number not found. Index: -1\n"

.text
.globl main

main:
    la   $t0, arr
    lw   $t1, target
    lw   $t2, size
    li   $t3, 0
    li   $t4, -1

loop:
    beq  $t3, $t2, nFound
    lw   $t5, 0($t0)
    beq  $t5, $t1, yFound
    addi $t0, $t0, 4
    addi $t3, $t3, 1
    j    loop

yFound:
    li   $v0, 4
    la   $a0, found
    syscall
    li   $v0, 1
    move $a0, $t3
    syscall
    j    exit

nFound:
    li   $v0, 4
    la   $a0, lost
    syscall

exit:
    li   $v0, 10
    syscall

