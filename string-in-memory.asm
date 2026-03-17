.data
	msg: .asciiz "Hello"

.text
.globl main

main:
	la $a0, msg
	li $v0, 4
	syscall
	li $v0, 10
	syscall