.data
A:      .word 10, 5, 6, 15, 17, 19, 25, 30, 12, 56
B:      .word 4, 15, 16, 5, 7, 9, 15, 10, 22, 6
C:      .space 40
text:   .asciiz "Result is: "
space:  .asciiz " "

.text
.globl main
main:
    li $t0, 0
    li $t1, 10
    la $t2, A
    la $t3, B
    la $t4, C

    li $v0, 4
    la $a0, text
    syscall

loop:
    beq $t0, $t1, done
    lw $t5, 0($t2)
    lw $t6, 0($t3)
    sub $t7, $t5, $t6
    sw $t7, 0($t4)

    li $v0, 1
    move $a0, $t7
    syscall

    li $v0, 4
    la $a0, space
    syscall

    addi $t0, $t0, 1
    addi $t2, $t2, 4
    addi $t3, $t3, 4
    addi $t4, $t4, 4
    j loop

done:
    li $v0, 10
    syscall
