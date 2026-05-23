# ORG 2000
	   MVI B,1E
	   LXI H,3000
	   MOV M,B
	   MVI D,10

LOOP:	   MOV A,M
	   ADD D
	   MOV M,A
	   INX H
	   DCR B
	   JNZ LOOP
	   HLT
// 7
