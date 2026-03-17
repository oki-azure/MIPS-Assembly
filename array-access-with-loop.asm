.data
	array: .word 1,2,3,4,5,6,7,8,9,10

.text
.globl main

main:
	# $s0 = array base address
	la $s0, array
	addi $s1, $0, 0 			# i = 0
	addi $t2, $0, 10 			# $t2 = 10
	
	loop:
		slt $t0, $s1, $t2 		# i < 10?
		beq $t0, $0, done 		# if not, then done
		sll $t0, $s1, 2 		# $t0 = i*4 (byte offset)
		add $t0, $t0, $s0 		# address of array[i]
		lw $t1, 0($t0) 			# $t1 = array[i]
		sll $t1, $t1, 3 		# $t1 = array[i] * 8
		sw $t1, 0($t0) 			# array[i] = array[i] * 8
		addi $s1, $s1, 1 		# i = i+1
		j loop 				# repeat

done:
	li $v0, 10
	syscall