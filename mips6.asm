.data
string: .asciiz "aramatur" 
haih_useg: .byte 'a'       
count: .word 0                  

.text
main:
    la $a0, string
    lb $t0, haih_useg
    li $t1, 0                    

loop:
    lb $t2, 0($a0)              
    beqz $t2, done              # t2=0 
    beq $t2, $t0, increment      # Хэрвээ $t2 регистрийн утга $t0-р хадгалсан 'a' үсэгтэй тэнцүү бол increment рүү үсэр
    j next                      

increment:
    addi $t1, $t1, 1

next:
    addi $a0, $a0, 1            # Мөрийг дараагийн үсэг рүү шилжүүлнэ
    j loop                      # Циклийг давтана

done:
    sw $t1, count               # Тоолох тоог санах ойд хадгална

    lw $a0, count               
    li $v0, 1                   
    syscall                     

    li $v0, 10                 
    syscall
