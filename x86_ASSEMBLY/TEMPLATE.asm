TITLE 
ASSUME CS: PROGRAM, DS: DATA, SS: STACK
PROGRAM SEGMENT
    MAIN:
        MOV AX, DATA
        MOV DS, AX
        
        
        
        
        PROGRAM_END:
            MOV AH, 4CH
            INT 21H
        
PROGRAM ENDS        
DATA SEGMENT:


DATA ENDS
STACK SEGMENT
    DB 256 DUP(0)
STACK ENDS    
END MAIN        