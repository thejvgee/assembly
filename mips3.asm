.data
    orolt_x:  .asciiz "x: "
    orolt_y:  .asciiz "y: "
    orolt_t:  .asciiz "t: "
    result_msg: .asciiz "Ur dun: "
    newline:   .asciiz "\n"

.text
    .globl main

main:
    li $v0, 4
    la $a0, orolt_x
    syscall
    
    li $v0, 5
    syscall
    
    move $t0, $v0
    li $v0, 4
    la $a0, orolt_y
    syscall
    
    li $v0, 5
    syscall
    
    move $t1, $v0
    li $v0, 4
    la $a0, orolt_t
    syscall
    
    li $v0, 5
    syscall
    
    move $t2, $v0
    add $t3, $t0, $t1
    mul $t3, $t3, $t2
    addi $t3, $t3, 3
    li $v0, 4
    la $a0, result_msg
    syscall

    li $v0, 1
    move $a0, $t3
    syscall

    li $v0, 4
    la $a0, newline
    syscall

    li $v0, 10
    syscall
