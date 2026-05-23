.data
    prompt:     .asciiz "utga oruulna uu: "
    isPal:      .asciiz "palindrome mon!\n"
    notPal:     .asciiz "palindrome bish.\n"
    newline:    .asciiz "\n"
.text
.globl main
main:
    li $v0, 4
    la $a0, prompt
    syscall
    li $v0, 5
    syscall
    move $t0, $v0
    
    li $t1, 31          # Left bit position (31 to 0)
    li $t2, 0           # Right bit position (0 to 31)
    
check_palindrome:
    bge $t2, $t1, is_palindrome  # If right ≥ left, it's palindrome
    
    # Get left bit
    srlv $t3, $t0, $t1     # Shift right by left position
    andi $t3, $t3, 1       # AND awhin tyuld 1bit utga hergteo
    
    # Get right bit
    srlv $t4, $t0, $t2     # Shift right by right position
    andi $t4, $t4, 1
    
    # haritsuulna bit uud
    bne $t3, $t4, not_palindrome
    
    # Move pointers
    addi $t1, $t1, -1      # left pointer--
    addi $t2, $t2, 1       # right pointer++
    
    j check_palindrome
    
is_palindrome:
    li $v0, 4
    la $a0, isPal
    syscall
    
    # Print binary representation
    move $a0, $t0
    jal print_binary
    
    j exit
    
not_palindrome:
    # Print failure message
    li $v0, 4
    la $a0, notPal
    syscall
    
    # Print binary representation
    move $a0, $t0
    jal print_binary
    
exit:
    li $v0, 10
    syscall

print_binary:
    move $t6, $a0           # Save number to print
    li $t7, 31              # Counter for 32 bits
    
print_loop:
    # Get current bit
    srlv $t5, $t6, $t7     # Shift right
    andi $t5, $t5, 1       # Mask bit
    
    # Print bit
    add $a0, $t5, 48       # Convert to ASCII (48 = '0')
    li $v0, 11             # Print character
    syscall
    
    andi $t5, $t7, 3       # Check if position is multiple of 4
    bnez $t5, skip_space
    li $a0, 32             # Space character
    li $v0, 11
    syscall
    
skip_space:
    addi $t7, $t7, -1
    bgez $t7, print_loop
    la $a0, newline
    li $v0, 4
    syscall
    jr $ra