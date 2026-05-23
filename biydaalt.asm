# ORG 1000
	   MVI B,02
	   MVI D,05
	   MOV A,B
	   ADD D
	   MOV B,A
	   MVI A,00
	   MVI E,02

LOOP1:	   ADD B
	   DCR E
	   JNZ LOOP1
	   MVI D,05

LOOP2:	   RLC
	   DCR D
	   JNZ LOOP2
	   MOV B,A
	   MVI A,0A
	   MVI D,08
	   SUB D
	   MVI C,02
	   MOV D,A
	   MVI A,00

LOOP3:	   ADD D
	   DCR C
	   JNZ LOOP3
	   ORA B
	   STA 2000
	   HLT
