.data
prompt: .asciz "Enter n: "
star:   .asciz "*"
newline:.asciz "\n"

    .text
    .globl main
main:
    # Print prompt
    li a7, 4           # print string
    la a0, prompt
    ecall

    # Read integer n
    li a7, 5           # read int
    ecall
    mv s0, a0          # s0 = n

    li s1, 1           # line counter i = 1

line_loop:
    bgt s1, s0, exit   # if i > n -> exit

    # inner loop: print i stars
    mv s2, s1          # s2 = number of stars to print

star_loop:
    blez s2, after_line
     li a7, 4
    la a0, star
    ecall
    addi s2, s2, -1
    j star_loop

after_line:
    # print newline
    li a7, 4
    la a0, newline
    ecall

    addi s1, s1, 1     # i++
    j line_loop

exit:
    li a7, 10
    ecall         # exit
