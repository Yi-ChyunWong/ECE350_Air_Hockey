nop             # Sort
nop             # Author: Jack Proudfoot
nop             
nop
init:
addi $29, $0, 256        # $sp = $29 = 256
addi $27, $0, 3840       # $27 = 3840 address for bottom of heap
addi $8, $0, 50
addi $9, $0, 3
sw $9, 0($8)
addi $9, $0, 1
sw $9, 1($8)
addi $9, $0, 4
sw $9, 2($8)
addi $9, $0, 2
sw $9, 3($8)
add $4, $0, $8
j main
malloc:                     # $a0 = number of words to allocate
sub $27, $27, $4           # allocate $a0 words of memory
blt $29, $27, mallocep      # check for heap overflow
mallocep:
add $2, $27, $0
jr $31
buildlist:                  # $a0 = memory address of input data
sw $31, 0($29)
addi $29, $29, 1
add $8, $4, $0         # index of input data
add $9, $0, $0       # current list pointer
addi $4, $0, 0
jal malloc
addi $11, $2, -3           # list head pointer
lw $10, 0($8)              # load first data value
j blguard
blstart:
addi $4, $0, 3
jal malloc
sw $10, 0($2)              # set new[0] = data
sw $9, 1($2)              # set new[1] = prev
sw $0, 2($2)            # set new[2] = next
sw $2, 2($9)              # set curr.next = new
addi $8, $8, 1            # increment input data index
lw $10, 0($8)              # load next input data value
add $9, $0, $2         # set curr = new
blguard:
bne $10, $0, blstart
add $2, $11, $0         # set $v0 = list head
addi $29, $29, -1
lw $31, 0($29)
jr $31
sort:                       # $a0 = head of list
sw $31, 0($29)
addi $29, $29, 1
sortrecur:
addi $15, $0, 0          # $t7 = 0
add $8, $4, $0         # $t0 = head
add $9, $8, $0         # $t1 = current
j siguard
sortiter:
lw $10, 0($9)              # $t2 = current.data
lw $11, 0($14)              # $t3 = current.next.data
blt $10, $11, sinext
addi $15, $0, 1          # $t7 = 1
lw $12, 1($9)              # $t4 = current.prev
bne $12, $0, supprev
j supprevd
supprev:
sw $14, 2($12)              # current.prev.next = current.next
supprevd:
sw $12, 1($14)              # current.next.prev = current.prev
lw $13, 2($14)              # $t5 = current.next.next
bne $13, $0, supnnprev
j supnnprevd
supnnprev:
sw $9, 1($13)              # current.next.next.prev = current
supnnprevd:
sw $13, 2($9)              # current.next = current.next.next
sw $9, 2($14)              # current.next.next = current
sw $14, 1($9)              # current.prev = current.next
bne $8, $9, sinext
add $8, $14, $0         # head = current.next
sinext:
add $9, $14, $0         # $t1 = current.next
siguard:
lw $14, 2($9)              # $t6 = current.next
bne $14, $0, sortiter
add $4, $8, $0
bne $15, $0, sortrecur
add $2, $8, $0         # $v0 = head
addi $29, $29, -1
lw $31, 0($29)
jr $31
main:
jal buildlist
add $8, $2, $0         # $t0 = head of list
add $4, $8, $0         # $a0 = head of list
jal sort
add $8, $2, $0         # $t0 = head of sorted list
add $13, $0, $0
add $14, $0, $0
add $9, $8, $0
j procguard
proclist:
lw $10, 0($9)
add $13, $13, $10
sll $14, $14, 3
add $14, $14, $13
lw $9, 2($9)
procguard:
bne $9, $0, proclist
stop:
nop
nop
nop
j stop
