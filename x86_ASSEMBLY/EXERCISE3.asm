TITLE EXERCISE2
ASSUME CS:PROGRAM, DS:DATA
PROGRAM SEGMENT
    EXERCISE2:   
        MOV AX, DATA
        MOV DS, AX
        MOV CX, 40
        LEA SI, BUFFER     
        
        ;PRINT WELCOME MESSAGE  
        LEA DX, WELCOME
        MOV AH, 9
        INT 21H  
            
        READ_CHAR:                                                
            MOV AH, 8
            INT 21H 
            CMP AL, 13
            JE CHECK_EMPTY_STRING
            CMP AL, '.'
            JE PRINT_CHAR
            CMP AL, ' '
            JE PRINT_CHAR
            CMP AL, 'A'
            JB READ_CHAR
            CMP AL, 'Z'
            JBE PRINT_CHAR
            CMP AL, 'a'
            JB READ_CHAR
            CMP AL, 'z'
            JBE PRINT_CHAR
            JMP READ_CHAR
        
        PRINT_CHAR:
            MOV DL, AL
            MOV AH, 2
            MOV [SI], AL
            INC SI
            INT 21H
            LOOP READ_CHAR
            
        CHECK_EMPTY_STRING:
            MOV AH, 9
            CMP CX, 40
            JNE PRINT_STRING
            LEA DX, EMPTY_STRING_MSG
            INT 21H
            JMP PROGRAM_END
            
        PRINT_STRING:
            LEA DX, PRINT_STRING_MSG    
            LEA SI, BUFFER
            MOV AH, 9  
            INT 21H   
            MOV BX, CX
            MOV CX, 40
            SUB CX, BX
            MOV AH, 2           
                        
            STRING_LOOP:
                MOV DL, [SI]
                CMP DL, ' '     
                JE PRINT
                CMP DL, '.'
                JE PRINT
                CMP DL, 'Z'
                JBE IS_UPPERCASE
                CMP DL, 'z'
                JBE IS_LOWERCASE
                JMP ERROR 
             
             IS_UPPERCASE:
                ADD DL, 32
                JMP PRINT
             
             IS_LOWERCASE:
                SUB DL, 32
                JMP PRINT
                
             PRINT:
                INT 21H 
                INC SI
                LOOP STRING_LOOP
                JMP PROGRAM_END      
                
        
        ERROR:
            LEA DX, ERROR_MSG
            MOV AH, 9
            INT 21H        
            
        PROGRAM_END:
            MOV AH, 4CH    
            INT 21H                
        
PROGRAM ENDS        
DATA SEGMENT
        WELCOME DB "WELCOME!", 10, 13, "PLEASE ENTER A STRING: $"
        EMPTY_STRING_MSG DB 10 ,13, "YOU HAVE NOT ENTERED ANY CHARACTERS$" 
        PRINT_STRING_MSG DB 10 ,13, "YOUR STRING IS: $"      
        ERROR_MSG DB "ERROR!$"
        BUFFER DB 40 DUP(0)
        MAX_LENGTH DW 40
DATA ENDS
        END EXERCISE2