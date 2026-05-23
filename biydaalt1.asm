
# ORG 1000H
	   MVI B,06
	   MVI E,02
	   MVI A,68
	   MVI C,05
	   MVI D,05
	   LXI H,2000
	   MOV A,B
	
	   RAL
	   MOV B,E
	   MVI C,00

LOOP1:	   ADD H
	   DCR B
	   JNZ LOOP1
	   LXI H,0000
	   MOV B,D

LOOP2:	   RAL
	   DCR B
	   JNZ LOOP2
	   MVI A,68
	   MVI B,08
	   DCR A
	   MOV H,A
	   LXI D,0000
	   MVI C,05

LOOP3:	   ADD H
	   DCR C
	   JNZ LOOP3
	   MOV A,L
	   ADD H
	   STA 2000
	   HLT
