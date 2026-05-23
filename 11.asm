#org 3000

  MVI B, 0A  
LXI H,2000   
SUM_LOOP:
INR C  
  ADD C                      
  DCR B           
  JNZ SUM_LOOP    

  MOV M,A
HLT  
//12
