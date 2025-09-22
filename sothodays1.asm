.data
prompt: .asciz "enter an integer between 1 and 7 \n"
error_msg: ."only number between 1 and 7 is acceptable \n"

# the sesotho days 
mantaha:  .asciz "Mantaha \n"
labobeli: .asciz "Labobeli \n"
laboraro: .asciz "Laboraro \n"
labone:   .asciz "Labone \n"
labohlano:.asciz "Labohlano \n"
moqebelo: .asciz "Moqebelo \n"
sontaha:  .asciz "Sontaha \n"

.text
.globl main
main:
    # print the prompt mesage
    la a0, prompt
    li a7, 4
    ecall
    
    # reading integer
    li a7, 5
    ecall
    mv s0, a0
    
    li t1, 1
    blt s0, t1, Error
    li t1, 7
    bgt s0, t1, Error
    
    li t0, 1
    beq s0, t0, Monday
    li t0, 2
    beq s0, t0, Tuesday
    li t0, 3
    beq s0, t0, Wednesday
    li t0, 4
    beq s0, t0, Thursday
    li t0, 5
    beq s0, t0, Friday
    li t0, 6
    beq s0, t0, Saturday
    li t0, 7
    beq s0, t0, Sunday
    
    # else print the error message 
 Error:
    la a0, error_msg
    li a7, 4
    ecall
    j exit
    
Monday:
     la a0, mantaha
     li a7, 4
     ecall
     j exit
     
Tuesday:
     la a0, labobeli
     li a7, 4
     ecall
     j exit
     
Wednesday:
     la a0, laboraro
     li a7, 4
     ecall
     j exit
     
Thursday:
     la a0, labone 
     li a7, 4
     ecall
     j exit
     
Friday:
    la a0, labohlano
    li a7, 4
    ecall
    j exit
    
Saturday:
    la a0, moqebelo
    li a7, 4
    ecall
    j exit
    
Sunday:
    la a0, sontaha
    li a7, 4
    ecall
    
exit:
   li a7, 10
   ecall