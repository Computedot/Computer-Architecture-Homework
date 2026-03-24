TITLE EXERCISE2
ASSUME CS:PROGRAM, DS:DATA
PROGRAM SEGMENT
    EXERCISE2:   
        MOV AX, DATA
        MOV DS, AX
        MOV BL, 0                   ;BL WILL BE USED AS A COUNTER FOR THE PROGRAM LOOP
        
        LOOP_START:
        
            ;PRINT WELCOME MESSAGE  
            LEA DX, WELCOME
            MOV AH, 9
            INT 21H  
            
            ;READ NUMBER WITHOUT PRINTING
            GET_NUMBER:
                MOV AH, 8
                INT 21H       
                CMP AL, 57         ;COMPARE THE ASCII VALUE OF THE READ NUMBER WITH 57 (ASCII VALUE OF 9)
                JA GET_NUMBER      ;IF THE ASCII VALUE OF THE READ NUMBER IS GREATER THAN 57, READ THE NUMBER AGAIN. IF NOT, PROCEED 
                CMP AL, 48         ;COMPARE THE READ NUMBER AGAIN, WITH 48 (ASCII VALUE OF 0).
                JB GET_NUMBER      ;IF THE ASCII VALUE OF THE READ NUMBER IS LOWER THAN 48, READ THE NUMBER AGAIN. IF NOT, PROCEED
            
            ;PRINT THE NUMBER
            MOV DL, AL
            MOV AH, 2
            INT 21H
            
            ;CHECK IF THE NUMBER IS 0
            CHECK_ZERO:
                CMP DL, 48          ;COMPARE THE ASCII VALUE OF READ NUMBER WITH ASCII VALUE OF 0
                JNE CHECK_ODD_EVEN  ;IF THE NUMBER IS NOT 0, PROCEED TO CHECK IF THE NUMBER IS ODD/EVEN. IF IT IS EQUAL, PRINT A MESSAGE AND JUMP TO THE END OF THE PROGRAM
                LEA DX, ZERO
                MOV AH, 9
                INT 21H
                JMP LOOP_END        ;IF NUMBER IS 0, THEN JUMP TO END OF LOOP
            
            ;CHECK IF THE NUMBER IS ODD OR EVEN
            CHECK_ODD_EVEN:
                MOV CL, DL          ;MOVE THE NUMBER FROM DL TO CL
                MOV AH, 0           ;CLEAR THE VALUE OF AH
                MOV DH, 2
                DIV DH              ;DIVIDE ASCII VALUE OF NUMBER BY 2
                CMP AH, 0           ;COMPARE THE REMAINDER WITH 0
                JE IS_EVEN          ;IF REMAINDER = 0, NUMBER IS EVEN
                JNE IS_ODD          ;ELSE, NUMBER IS ODD
            
            IS_EVEN:
                LEA DX, EVEN
                MOV AH, 9
                INT 21H
                JMP LOOP_END        ;JUMP TO END OF LOOP, TO AVOID THE IS_ODD SEGMENT
             
            IS_ODD:
                LEA DX, ODD
                MOV AH, 9
                INT 21H
                
        LOOP_END:
                INC BL
                CMP BL, 5
                JB LOOP_START
        
        PROGRAM_END:
            MOV AH, 4CH    
            INT 21H                
        
PROGRAM ENDS        
DATA SEGMENT
        WELCOME DB "WELCOME!", 10, 13, "PLEASE ENTER A NUMBER FROM 0 TO 9: $"
        ZERO DB 10 ,13, "THE NUMBER YOU HAVE ENTERED IS ZERO$" 
        ODD DB 10 ,13, "THE NUMBER YOU HAVE ENTERED IS ODD$"
        EVEN DB 10 ,13, "THE NUMBER YOU HAVE ENTERED IS EVEN$"     
DATA ENDS
        END EXERCISE2