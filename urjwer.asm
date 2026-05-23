
.data
number1: .word 5
number2: .word 4
result:  .word 0
newline: .asciiz "\n"  

.text
.globl main

main:
    lw $t0, number1      
    lw $t1, number2      


    li $t2, 0            
    li $t3, 0           

multiply_loop:
    beq $t3, $t1, end_loop 
    add $t2, $t2, $t0     
    addi $t3, $t3, 1      
    j multiply_loop         

end_loop:

    sw $t2, result         
    li $v0, 1             
    move $a0, $t2          
    syscall

    li $v0, 4              # Print string syscall
    la $a0, newline        # Load address of newline
    syscall


    li $v0, 10             # Exit syscall
    syscall
