#org 3000
   MVI B, 2
MVI C, 5
MVI D, 4
MVI E, 1

LOOP:
    MOV A,B
    CMP C
    JNC LOOP1
    XCHG
    MOV B,A
    MOV A,C
    MOV C,B
    MOV B,A
LOOP1:
    MOV A,C
    CMP D
    JNC LOOP2
    XCHG
    MOV C,A
    MOV A,D
    MOV D,C
    MOV C,A
LOOP2:
    MOV A,D
    CMP E
    JNC LOOP3
    XCHG
    MOV D,A
    MOV A,E
    MOV E,D
    MOV D,A
    JMP LOOP
LOOP3:

    HLT

//16
