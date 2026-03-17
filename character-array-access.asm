# This code starts with an array of uppercase letters in memory and converts all of them to uppercase

.data
	chararray: .byte 'a','b','c','d','e','f','g','h','i','k'

.text
.globl main

main:
	# $s0 = base address of chararray, $s1 = i
	la $s0, chararray
	addi $s1, $0, 0 # i = 0
	addi $t0, $0, 10 # $t0 = 10
	
	loop: 
		beq $t0, $s1, done # if i = = 10, exit loop
		add $t1, $s1, $s0 # $t1 = address of chararray[i]
		lb $t2, 0($t1) # $t2 = array[i]
		addi $t2, $t2, -32 # convert to upper case: $t2 = $t2 − 32
		sb $t2, 0($t1) # store new value in array: # chararray[i] = $t2
		addi $s1, $s1, 1 # i = i+1
		j loop # repeat 
	done:
		li $v0, 10
		syscall