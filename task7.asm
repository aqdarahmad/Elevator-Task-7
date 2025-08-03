CODE SEGMENT
    ASSUME CS:CODE,DS:CODE,SS:CODE,ES:CODE

CREG       EQU 26H
PC         EQU 24H
PB         EQU 22H
PA         EQU 20H
           ORG 1000H
           MOV AL,90H
           OUT CREG,AL
           
           MOV AL,0F6H
           OUT PC ,AL

             L2:IN AL,PA
             AND AL,0F0H
           CMP AL,40H
           JE L1
           JNE L2
           L1  :   MOV AL,0B0H
           OUT PC ,AL
                     MOV AL,10110000B
           OUT PB,AL

CODE ENDS
     END
