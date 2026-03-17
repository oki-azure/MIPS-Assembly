# MARS-friendly version using labels

.data
buf: .space 64              # reserve 64 bytes in .data (word-aligned)

.text
.globl main
main:
    # We'll jump to the label 'target' instead of a hard-coded address.
    la    $s0, target       # $s0 = address of 'target'
    jr    $s0               # jump to target
    nop                     # make behavior consistent if delay slots are enabled

    addi  $s1, $0, 1     # (this will NOT execute if delay slots are disabled)
    sra   $s1, $s1, 2       # (this will NOT execute if delay slots are disabled)

target:   
	la $s1, buf		# $s1 ? 0x10010000 (word-aligned, mapped)
	li $t0, 12345		# load 0x3039 into $t1
	sw $t0, 8($s1)         # write 12345 at buf+44
	lw $s2, 8($s1)		# OK: 44 is multiple of 4 and within 64 bytes, read it back into $s2 (should be 12345 now)		
    	
    	li $t1, 0xbeef
    	sw $t1, 16($s1)
    	lw $s3, 16($s1)         
    	li $v0, 10
    	syscall
