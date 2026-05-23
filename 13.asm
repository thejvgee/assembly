# ORG 100
	   LXI H,2000
	   MVI B,06
	   MVI C,0A

L1:	   ADD C
	   DCR B
	   JNZ L1
	   LXI H,3000
	   MOV M,A
	   HLT