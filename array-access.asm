.data
	array: .word 1,2,3,4,5

.text
.globl main

main:
	# $s0 = base address of array
	la $s0, array
	lw $t1, 0($s0) # $t1 = array[0]
	sll $t1, $t1, 3 # $t1 = $t1 << 3 = $t1 * 8
	sw $t1, 0($s0) # array[0] = $t1
	lw $t1, 4($s0) # $t1 = array[1]
	sll $t1, $t1, 3 # $t1 = $t1 << 3 = $t1 * 8
	sw $t1, 4($s0) # array[1] = $t1
	
	li $v0, 10
    	syscall