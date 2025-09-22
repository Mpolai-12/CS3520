.data
prompt_msg: .asciz "enter the number of cattles: \n"
result_msg1: .asciz "not enough for bohali \n"
result_msg2: .asciz "small herd \n"
result_msg3: .asciz "wealthy cattle owner \n"

.text 
.global main
main:
    # getting input from the user
    li a7, 4 # system call for printing string 
    la a0, prompt_msg
    ecall
    
    li a7,  5 # system call for reading integer
    ecall
    mv s0, a0  # store the number of cattle in s0
    
    li t0,  10 # load threshold into t0
    blt  s0, t0, not_enough
    
    li t1, 20
    blt s0, t1, small
    
    la a0, result_msg3
    li a7, 4
    ecall
    j exit
    
not_enough:
     la a0, result_msg1
     li a7, 4
     ecall
     j exit
           
small:
    la a0, result_msg2
    li a7, 4
    ecall
       
exit:
    li a7,  10
    ecall
    
    
