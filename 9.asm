# ORG 3000
	   LXI H,2000
	   MVI C,01
	   MVI B,1E
	   MVI D,0A

LOOP:	   MOV A,C
	   INX H
	   INR C
CPI 0
	   DCR B
	   JNZ LOOP
	   HLT

//9