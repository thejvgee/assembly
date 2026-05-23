# ORG 2000H
	   LXI H,2000
	   MVI C,01
	   MVI B,64

LOOP:	   MOV A,C
	   INX H
	   INR C
	   DCR B
	   JNZ LOOP
	   HLT
