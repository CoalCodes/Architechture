.data
A:      .float 3.5, 2.0, 7.1, 5.5, 1.3      # Array A
B:      .float 1.2, 0.5, 2.1, 3.3, 1.1      # Array B
C:      .space 20                           # Reserve space for 5 floats

N:      .word 5
newline: .asciiz "\n"

.text
.globl main

main:
    #Load important variables
    lw   $t0, N        # $t0 = N
    la   $t1, A        # A[i]
    la   $t2, B        # B[i]
    la   $t3, C        # C[i]
    li   $t4, 0        # i = 0

loop:
    beq  $t4, $t0, postLoop # if i == N, end loop
    lwc1 $f2, 0($t1) # A[i] -> $f2
    lwc1 $f4, 0($t2) # B[i] -> $f4
    sub.s $f6, $f2, $f4 # C[i] = A[i] - B[i]
    swc1 $f6, 0($t3)# Store result in C[i]
    # Increment pointers
    addi $t1, $t1, 4     # A++
    addi $t2, $t2, 4     # B++
    addi $t3, $t3, 4     # C++
    addi $t4, $t4, 1     # i++
    j loop

postLoop:
    # Print C
    la   $t3, C         # Reset C
    li   $t4, 0         # Reset i

printLoop:
    beq  $t4, $t0, exit
    lwc1 $f12, 0($t3)   # C[i] -> $f12
    li   $v0, 2         # Load float print code
    syscall
    li   $v0, 4
    la   $a0, newline
    syscall
    # Increment pointers
    addi $t3, $t3, 4 # C++
    addi $t4, $t4, 1 # i++
    j printLoop

exit:
    li   $v0, 10 #Load exit code
    syscall
