.data
prompt: .asciz "enter the quantity of grains: \n"
result_msg: .asciz "Number of Makopokopo: "
remainder_msg: .asciz "Remaing grains: \n"

.text
.global main
main:
    # prompt the user for input
    li a7, 4 # syatem  call for printing string
    la a0, prompt # load addres of the prompt message
    ecall #print the prompt
    
    li a7, 5 # system call for reading integer
    ecall
    mv s0, a0 # store total grains in s0
    
    # calculate makopokopo units (total grains / 20 liters)
    li t0, 20 # load 20 into to
    div s1, s0, t0 # s1 = total grains / 20
    
    #calculating the reminder
    rem s2, s0, t0 # s2= total grains % 20
    
    # print makopokopo message
    li a7, 4
    la a0, result_msg
    ecall
    
    #print makopokopo units
    li a7, 1 # system call for priting integers
    mv a0, s1 # load makopokopo units into a0
    ecall
    
    # printing remainder message
    li a7, 4
    la a0, remainder_msg
    ecall
    
    #printing remainder units
    li a7, 1
    mv a0, s2
    ecall
    
    # exiting the program
    li a7, 10 # system call for exiting the program
    ecall 
