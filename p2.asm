.data
arr:    .word 10, 3, 45, 90, 12
text:   .asciiz "Largest in given array is "
newline: .asciiz "\n"

.text
.globl main
main:
    la $t0, arr
    lw $t1, 0($t0)
    li $t2, 1
    li $t3, 5

loop:
    beq $t2, $t3, done
    mul $t4, $t2, 4
    add $t5, $t0, $t4
    lw $t6, 0($t5)
    ble $t6, $t1, skip
    move $t1, $t6

skip:
    addi $t2, $t2, 1
    j loop

done:
    li $v0, 4
    la $a0, text
    syscall

    li $v0, 1
    move $a0, $t1
    syscall

    li $v0, 4
    la $a0, newline
    syscall

    li $v0, 10
    syscall
