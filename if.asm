# $s0 = f, $s1 = g, $s2 = h, $s3 = i, $s4 = j
addi $s3, $0, 0x44
addi $s4, $0, 0x44
addi $s1, $0, 0xdad
addi $s2, $0, 0xbad

if:
	bne $s3, $s4, L1 # if i != j, skip if block ; branch doesn't occur; if-block executes
	add $s0, $s1, $s2 # if block: f = g+h

L1:
	sub $s0, $s0, $s3 # f = f ? i