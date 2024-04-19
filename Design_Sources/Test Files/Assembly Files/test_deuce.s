# r1  = p1_score
# r2  = p2_score
# r8  = deuce_status
# r9  = deuce_memory_addr
# r13 = 13
# r14 = 14

nop
nop
nop
nop

check_sensors:
    nop
    nop
    lw $r11, 11($0)
    nop
    nop
    bne $r11, $0, clear_mem_11
    nop
    nop
    lw $r12, 12($0)
    nop
    nop
    bne $r12, $0, clear_mem_12
    j check_sensors

clear_mem_11:
    nop
    nop
    jal check_deuce
    nop
    nop
    bne $r8, $0, is_deuce_p1
    p1_add_1:
    nop
    nop
    add $r1, $r1, $r11
    return_clear_mem_11:
    nop
    nop
    sw $0, 11($0)
    nop
    nop
    j check_sensors

clear_mem_12:
    nop
    nop
    jal check_deuce
    nop
    nop
    bne $r8, $0, is_deuce_p2
    p2_add_1:
    nop
    nop
    add $r2, $r2, $r12
    return_clear_mem_12:
    nop
    nop
    sw $0, 12($0)
    nop
    nop
    j check_sensors

check_deuce:
    nop
    nop
    lw $r9, 9($0)
    nop
    nop
    add $r8, $0, $r9
    nop
    nop
    jr $ra

is_deuce_p1:
    nop
    nop
    addi $r14, $0, 14
    nop
    nop
    addi $r13, $0, 13
    nop
    nop
    # branch if p1 != 13, p1++
    bne $r1, $r13, p1_add_1
    nop
    nop
    # branch if p2 != 14, p1++
    bne $r2, $r14, p1_add_1
    nop
    nop
    # if p1 = 13, p2 = 14, make p2 = 13
    add $r2, $0, $r13
    nop
    nop
    j return_clear_mem_11

is_deuce_p2:
    nop
    nop
    addi $r14, $0, 14
    nop
    nop
    addi $r13, $0, 13
    nop
    nop
    # branch if p2 != 13, p2++
    bne $r2, $r13, p2_add_1
    nop
    nop
    # branch if p1 != 14, p2++
    bne $r1, $r14, p2_add_1
    nop
    nop
    # if p1 = 14, p2 = 13, make p1 = 13
    add $r1, $0, $r13
    nop
    nop
    j return_clear_mem_12