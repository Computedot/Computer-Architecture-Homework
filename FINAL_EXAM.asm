;STYLIANOS CHRISTOS STEFANIS - 2024119
TITLE 2024119B1 
ASSUME CS: PROGRAM, DS: DATA, SS: STACK
PROGRAM SEGMENT
    MAIN:     
        MOV AX, DATA
        MOV DS, AX 
        
        READ_CHARACTERS:
            MOV BL, 0 
            MOV BH, 0
            MOV SI, 0 
            LEA DX, ENTER_CHARS_STRING
            MOV AH, 9
            INT 21H
            
            MOV AH, 8
            INT 21H
            MOV BUFFER[SI], AL
            INC SI
            MOV AH, 8
            INT 21H
            MOV BUFFER[SI], AL
            
        CHECK_FIRST_CHAR:
                MOV AL, BUFFER[0]
                CMP AL, 'A'
                JB WRONG_CHARACTERS
                CMP AL, 'Z'
                JBE FIRST_CHAR_UPPERCASE
                CMP AL, 'a'
                JB WRONG_CHARACTERS
                CMP AL, 'z'
                JBE FIRST_CHAR_LOWERCASE  
                
                FIRST_CHAR_UPPERCASE:
                    INC BL
                    JMP CHECK_SECOND_CHAR
                    
                FIRST_CHAR_LOWERCASE:
                    INC BH 
                
        CHECK_SECOND_CHAR:                        
                MOV AL, BUFFER[1]
                CMP AL, 'A'
                JB WRONG_CHARACTERS
                CMP AL, 'Z'
                JBE SECOND_CHAR_UPPERCASE
                CMP AL, 'a'
                JB WRONG_CHARACTERS
                CMP AL, 'z'
                JBE SECOND_CHAR_LOWERCASE  
                
                SECOND_CHAR_UPPERCASE:
                    INC BL
                    JMP CHECK_CHARACTERS
                    
                SECOND_CHAR_LOWERCASE:
                    INC BH
                    
         CHECK_CHARACTERS: 
            ;BOTH BH AND BL SHOULD BE EQUAL TO 1, WHICH MEANS THAT EXACTLY ONE LOWERCASE AND ONE UPPERCASE CHARACTERS HAVE BEEN ENTERED
            CMP BL, 1
            JE CORRECT_CHARACTERS
            CMP BH, 1
            JE CORRECT_CHARACTERS 

        WRONG_CHARACTERS:       
            LEA DX, WRONG_CHARS_STRING
            MOV AH, 9
            INT 21H
            JMP READ_CHARACTERS
            
        CORRECT_CHARACTERS: 
            MOV DL, BUFFER[0]
            MOV AH, 2
            INT 21H
            
            MOV DL, BUFFER[1]
            MOV AH, 2
            INT 21H  
                       
        COMPARE_CHARACTERS:  
            ;THE BH REGISTER SHOULD HAVE THE BIGGER ASCII VALUE, WHEREAS THE BL REGISTER SHOULD HAVE THE LOWER ASCII VALUE
            MOV BH, BUFFER[0]
            MOV BL, BUFFER[1]
            
            CMP BH, BL
            JG CALCULATE_DIFFERENCE
            MOV BH, BUFFER[1]
            MOV BL, BUFFER[0]
            
        CALCULATE_DIFFERENCE:   
            LEA DX, SHOW_DIFFERENCE_STRING
            MOV AH, 9
            INT 21H
            
            SUB BH, BL ;GET THE DIFFERENCE IN NUMERIC VALUES
            CMP BH, 9
            JG TWO_DIGIT
            
        ONE_DIGIT:
            MOV DL, BH
            ADD DL, 30H
            MOV AH, 2
            INT 21H
            JMP PROGRAM_END
            
        TWO_DIGIT:
            MOV AL, BH
            MOV AH, 0
            DIV TEN
            
            MOV BL, AL
            MOV BH, AH
            
            MOV DL, BL
            ADD DL, 30H
            MOV AH, 2
            INT 21H
            MOV DL, BH
            ADD DL, 30H
            MOV AH, 2
            INT 21H                                               
        
        PROGRAM_END:
            MOV AH, 4CH
            INT 21H
        
PROGRAM ENDS        
DATA SEGMENT
        ENTER_CHARS_STRING DB "PLEASE ENTER CHARACTERS: $"
        WRONG_CHARS_STRING DB 10 ,13, "CHARACTERS NOT VALID", 10, 13, "$"     
        SHOW_DIFFERENCE_STRING DB 10, 13, "THE DIFFERENCE IS: $"
        BUFFER DB 2 DUP(0)     
        TEN DB 10
DATA ENDS
STACK SEGMENT
    DB 256 DUP(0)
STACK ENDS    
END MAIN  