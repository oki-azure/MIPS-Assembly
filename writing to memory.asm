.data
num:    .word 42            # reserve a word with value 42
array:  .word 1, 2, 3, 4    # reserve 4 words with values 1,2,3,4
msg:    .asciiz "Hi!\n"     # reserve a string

.text
.globl main
main:
    # Print the string
    li $v0, 4
    la $a0, msg
    syscall

    # Store a new value into 'num'
    li $t0, 99              # load 99 into register $t0
    sw $t0, num             # store 99 into memory at 'num'

    # Exit
    li $v0, 10
    syscall