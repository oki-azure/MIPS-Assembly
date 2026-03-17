# $s0 = f, $s1 = g, $s2 = h, $s3 = i, $s4 = j
li $s3, 0x44
li $s4, 0x48
li $s1, 0xdad
li $s2, 0xbad

if:
	bne $s3, $s4, else # if i != j, branch to else; branch occurs, else-block executes
	add $s0, $s1, $s2 # if block: f = g+h
	j L2 # skip past the else block

else:
	li $s0, 0xdeaf
	sub $s0, $s0, $s3 # else block: f = f - i

L2:
	li $v0, 10
    	syscall