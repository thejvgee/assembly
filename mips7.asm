.data
numbers: .word 15, 2, 34, 7, 9, 1, 12, 25, 3, 10
message_max: .asciiz "Max: "
message_min: .asciiz "Min: " 
newline: .asciiz "\n"

.text
.globl main

main:
    la   $t0, numbers
    li   $t1, 10
    lw   $t2, 0($t0)  
    move $t3, $t2             

loop:
    lw   $t4, 0($t0)       
    bgt  $t4, $t3, max_utga_hadgalah
    j min_utga_shalgah               

max_utga_hadgalah:
    move $t3, $t4            # $t3-д max утгыг хадгална

min_utga_shalgah:
    blt  $t4, $t2, min_utga_hadgalah  # if t2>t4
    j next
min_utga_hadgalah:
    move $t2, $t4            # $t2=min 

next:
    addi $t0, $t0, 4         
    subi $t1, $t1, 1
    bnez $t1, loop

    li   $v0, 4              # Print string
    la   $a0, message_max
    syscall

    li   $v0, 1              # Print integer
    move $a0, $t3            # max=$a0
    syscall

    li   $v0, 4
    la   $a0, newline
    syscall

    li   $v0, 4              # Print string
    la   $a0, message_min
    syscall

    li   $v0, 1              # Print integer
    move $a0, $t2            # min=$a0
    syscall

    li   $v0, 10
    syscall
