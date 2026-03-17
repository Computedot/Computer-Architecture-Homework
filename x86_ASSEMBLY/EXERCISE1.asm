TITLE EXERCISE1
CODE SEGMENT
    PROGRAM:
        MOV AX, DATA
        MOV DS, AX

        ;Print the message "Total Result"
        LEA DX, MESSAGE
        MOV AH, 9
        INT 21H

        ;Calculate N^2 - 2N + 1
        MOV AL, NUMBER              ;Move NUMBER to AL
        MUL AL                      ;Multiply AL*AL, which is equal to NUMBER*NUMBER, and store it to AX
        MOV DL, AL                  ;The result is a 16bit number, of which we intend to use only the low 8bits, stores in AL.
                                    ;We are going to need the accumulator again, so we move the contents of AL to DL
        MOV AL, NUMBER              ;Move NUMBER to AL again
        MOV CL, 2
        MUL CL                      ;Multiple AL*DL, or NUMBER*2, and store it to AX
        SUB DL, AL                  ;The square of NUMBER is already stored in DL and NUMBER*2 is stored in AL, so we just have to
                                    ;substract the contents of AL and store it to DL

        INC DL

        ;Print the result of the previous calculations
        MOV AL, DL
        MOV DL, 10                  ;To print 2-digit numbers, we will calculate the quotient and and remainder of the division
                                    ;of the number by 10, and print them seperetaly as 2 different 1-digit numbers
        DIV DL
        MOV DL, AL                  ;Move the quotient from AL to DL
        MOV CL, AH                  ;Move the remainder from AH to CL
        ADD DL, 30H
        ADD CL, 30H
        MOV AH, 2
        INT 21H
        MOV DL, CL                  ;After having printed the quotient, we transfer the remainder stored in CL to print it
        MOV AH, 2
        INT 21H

        ;Return control to the OS
        MOV AH, 4CH
        INT 21H

    CODE ENDS
    DATA SEGMENT
        NUMBER DB 8
        MESSAGE DB "Total Result: ", 10, 13, "$"
    DATA ENDS
    END PROGRAM
