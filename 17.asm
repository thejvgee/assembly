#org 3000
    MVI B, 8
    MVI C, 11
    MVI D, 6
    LXI H, 2000H
    MOV A,B
    CMP C
    JC LOOP1
    MOV A,C
LOOP1:
    CMP D
    JC LOOP2
MOV A,D
    JMP LOOP3
LOOP2:
    MOV M,D
LOOP3:
STA 2000
    HLT
//17