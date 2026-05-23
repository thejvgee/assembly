.data
start_address:    .word 0x10010020
end_address:      .word 0x10010030        

too:              .word 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15

.text
.globl main

main:

    la   $t0, too                  
    li   $t1, 0 # sum = 0
    li   $t2, 15                    

loop:
    lw   $t3, 0($t0)    # massivin odoogin element utgiig t3 achalna         
    add  $t1, $t1, $t3             # sum=sum+i
    addi $t0, $t0, 4
    subi $t2, $t2, 1               # t2 = t2 - 1
    bnez $t2, loop                 # If t2 != 0, continue
    

    la   $t4, end_address          
    sw   $t1, 0($t4)               
    li   $v0, 10                  
    syscall
