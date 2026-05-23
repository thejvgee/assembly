.data
    unsorted: .word 15, 2, 34, 7, 9, 1, 12, 25, 3, 10
    message1: .asciiz "eremblegdeegui uyd:\n"
    message2: .asciiz "erembelsn uyd:\n"
    space: .asciiz " "
    newline: .asciiz "\n"
.text
    .globl main
main:
    la $t0, unsorted
    li $t1, 10

    li $v0, 4
    la $a0, message1
    syscall

print_unsorted:
    lw $a0, 0($t0)
    li $v0, 1
    syscall

    li $v0, 4
    la $a0, space
    syscall

    addi $t0, $t0, 4
    subi $t1, $t1, 1
    bnez $t1, print_unsorted
    

    li $t4, 10
    

outer_loop:
    subi $t4, $t4, 1
    la $t0, unsorted
    li $t5, 9

inner_loop:
    lw $t1, 0($t0)
    lw $t2, 4($t0)

    bge $t1, $t2, skip_swap # If $t1 >= $t2, skip swapping
    sw $t2, 0($t0)
    sw $t1, 4($t0)

skip_swap:
    addi $t0, $t0, 4
    subi $t5, $t5, 1
    bnez $t5, inner_loop
    bnez $t4, outer_loop

    li $v0, 4
    la $a0, message2
    syscall

    la $t0, unsorted
    li $t1, 10

print_sorted:

    lw $a0, 0($t0)
    li $v0, 1
    syscall

    li $v0, 4
    la $a0, space
    syscall

    addi $t0, $t0, 4
    subi $t1, $t1, 1
    bnez $t1, print_sorted

    li $v0, 4
    la $a0, newline
    syscall

    li $v0, 10
    syscall
