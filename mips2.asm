.data
orolt_name: .asciiz "Ner: "
orolt_age: .asciiz "Nas: "
orolt_gender: .asciiz "Huis(er/em): "
garalt_name: .asciiz "\nTanii ner: "
garalt_age: .asciiz "Tanii nas: "
garalt_gender: .asciiz "\nHuis: "
name: .space 50
age: .word 0
gender: .space 20 
.text
.globl main

main:
    li $v0, 4
    la $a0, orolt_name
    syscall

    li $v0, 8
    la $a0, name
    li $a1, 50
    syscall

    li $v0, 4
    la $a0, orolt_age
    syscall

    li $v0, 5
    syscall
    sw $v0, age

    li $v0, 4
    la $a0, orolt_gender
    syscall

    li $v0, 8
    la $a0, gender
    li $a1, 20
    syscall

    li $v0, 4
    la $a0, garalt_name
    syscall
    la $a0, name
    syscall

    li $v0, 4
    la $a0, garalt_age
    syscall
    lw $a0, age
    li $v0, 1
    syscall

    li $v0, 4
    la $a0, garalt_gender
    syscall
    la $a0, gender
    syscall
 
    li $v0, 10
    syscall
