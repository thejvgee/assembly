# ORG 2000
	   MVI C,01
	   MVI A,03
	   MVI B,05
	   ADD B

LOOP1:	  
	   STA 3000
	   DCR C
	   JNZ LOOP1
	   HLT
//8