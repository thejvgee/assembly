.data
    too: .word 1, 11, 3, 4, 25, 6, 21, 8, 9, 10
    message: .asciiz "Sondgoi too: "
    newline: .asciiz "\n"

.text
    .globl main

main:
    la $t0, too
    li $t1, 10
    li $t2, 0
    
loop:
    lw $t3, 0($t0)       
    andi $t4, $t3, 1     # (тэгш=0 сондгой=1)
    bnez $t4, print_odd  #t4>0
    j next
    
print_odd:
    li $v0, 4
    la $a0, message
    syscall
    
    li $v0, 1
    move $a0, $t3
    syscall
    
    li $v0, 4            # Мөр шилжүүлэх
    la $a0, newline
    syscall

next:
    addi $t0, $t0, 4     # Дараагийн тооны хаяг руу шилжих
    subi $t1, $t1, 1     
    bnez $t1, loop       # Хэрэв тоо үлдсэн бол дахин давтагдана
    
    li $v0, 10
    syscall
