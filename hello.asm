# Hello world in assembly language (MIPS)

.data
msg: .asciiz "Hello, World!\n"

.text
.globl main
main:
    li $v0, 4       # syscall code for print string
    la $a0, msg     # load address of msg into $a0
    syscall

    li $v0, 10      # syscall code for exit
    syscall