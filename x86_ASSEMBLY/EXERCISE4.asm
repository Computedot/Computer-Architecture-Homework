TITLE EXERCISE4
ASSUME CS: PROGRAM, DS: DATA, SS: STACK
PROGRAM SEGMENT
    MAIN:
        MOV AX, DATA
        MOV DS, AX
        MOV CL, 81   
        MOV CH, 0
        LEA SI, STRING 
        
        MOV AH, 9
        LEA DX, GIVE_STRING_MSG
        INT 21H    
        
        READ_CHAR:                                                
            MOV AH, 1
            INT 21H 
            CMP AL, '#'
            JE PROC_START
            MOV [SI], AL
            INC SI
            LOOP READ_CHAR
            
        PROC_START:
            MOV AH, 9
            LEA DX, GIVE_CHAR_MSG
            INT 21H
            MOV AH, 1
            INT 21H 
            CALL PROCEDURE
                   
            
        PROGRAM_END:
            MOV AH, 4CH    
            INT 21H
            
        PROCEDURE PROC                     
            MOV BL, 82
            SUB BL, CL
            MOV CL, BL
            MOV BL, 0
            
            CHAR_SEARCH:
                CMP [SI], AL
                JNE LOOP_END
                INC BL
                
            LOOP_END:
                DEC SI
                LOOP CHAR_SEARCH 
                
            CMP BL, 0
            JNE CHAR_EXISTS
            MOV AH, 9
            LEA DX, CHAR_NOT_FOUND_MSG  
            INT 21H
            RET
            
            CHAR_EXISTS:
                MOV AH, 9
                LEA DX, CHAR_FOUND_MSG 
                INT 21H  
                
                CMP BL, 9
                JG MORE_THAN_9_TIMES
                MOV AH, 2 
                MOV DL, BL
                ADD DL, 30H
                INT 21H
                RET
                
            MORE_THAN_9_TIMES: 
                MOV AH, 0
                MOV AL, BL
                MOV BL, 10
                DIV BL
                MOV DL, AL
                MOV DH, AH 
                ADD DL, 30H
                MOV AH, 2
                INT 21H
                MOV DL, DH  
                ADD DL, 30H
                INT 21H
                RET
           PROCEDURE ENDP     
                        
                
PROGRAM ENDS        
DATA SEGMENT
        GIVE_STRING_MSG DB "ENTER A STRING: $"
        GIVE_CHAR_MSG DB 10, 13, "ENTER A CHAR: $"
        CHAR_FOUND_MSG DB 10, 13, "THIS CHARACTER HAS BEEN FOUND N NUMBER OF TIMES: N = $"
        CHAR_NOT_FOUND_MSG DB 10, 13, "THIS CHARACTER HAS NOT BEEN FOUND$"
        STRING DB 256 DUP(0)
DATA ENDS
STACK SEGMENT
    DB 256 DUP(0)
STACK ENDS    
END MAIN  