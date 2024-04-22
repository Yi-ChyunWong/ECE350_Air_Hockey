# r1  = p1_score
# r2  = p2_score

# r4  = special_mode_status
# r5  = special_mode_memory_addr

# r7  = start_game_status

# r8  = deuce_status
# r9  = deuce_memory_addr

# r11 = p1_sensor
# r12 = p2_sensor

# r3  = 12
# r13 = 13
# r14 = 14
# r15 = 15

# r16 = p1_timer
# r17 = p1_timer_comparer
# address 17 = p1_timer_record

# r18 = p2_timer
# r19 = p2_timer_comparer
# address 19 = p2_timer_record

nop
nop
nop
nop

check_start_game:
    nop
    nop
    lw $r7, 7($0)
    nop
    nop
    bne $r7, $0, start_new_game
    nop
    nop
    j check_start_game

start_new_game:
    nop
    nop
    sw $0, 16($0)
    nop
    nop
    sw $0, 17($0)
    nop
    nop
    sw $0, 18($0)
    nop
    nop
    sw $0, 19($0)
    nop
    nop
    sw $0, 11($0)
    nop
    nop
    sw $0, 12($0)
    nop
    nop
    add $r1, $0, $0
    nop
    nop
    add $r2, $0, $0
    
    
check_scores:
    nop
    nop
    addi $r15, $0, 15
    nop
    nop
    bne $r1, $r15, check_p2_end_condition
    nop
    nop
    j endgame
    check_p2_end_condition:
    nop
    nop
    bne $r2, $r15, check_sensors
    nop
    nop
    j endgame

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
    jal check_p1_special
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
    j check_scores

clear_mem_12:
    nop
    nop
    jal check_deuce
    nop
    nop
    jal check_p2_special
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
    j check_scores

check_p1_special:
    nop
    nop
    lw $r16, 16($0)
    nop
    nop
    add $r17, $0, $r16
    nop
    nop
    jr $ra

check_p2_special:
    nop
    nop
    lw $r18, 18($0)
    nop
    nop
    add $r19, $0, $r18
    nop
    nop
    jr $ra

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
    bne $r17, $0, deuce_special_p1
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

deuce_special_p1:
    nop
    nop
    addi $r14, $0, 14
    nop
    nop
    addi $r13, $0, 13
    nop
    nop
    bne $r1, $r13, p1_not_13
    nop
    nop
    bne $r2, $r14, p1_add_2
    nop
    nop
    # if p1 = 13, p2 = 14
    addi $r1, $0, 14
    nop
    nop
    addi $r2, $0, 13
    nop
    nop
    j return_clear_mem_11

    p1_not_13:
    nop
    nop
    bne $r1, $r14, p1_not_13_not_14
    nop
    nop
    # p1 = 14
    j p1_add_1

    p1_not_13_not_14:
    nop
    nop
    addi $r3, $0, 12
    nop
    nop
    bne $r1, $r3, p1_add_2
    # p1 = 12
    nop
    nop
    bne $r2, $r14, p1_add_2
    # p1 = 12, p2 = 14
    nop
    nop
    addi $r1, $0, 13
    nop
    nop
    addi $r2, $0, 13
    nop
    nop
    j return_clear_mem_11

    p1_add_2:
    nop
    nop
    addi $r1, $r1, 2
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
    bne $r19, $0, deuce_special_p2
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

deuce_special_p2:
    nop
    nop
    addi $r14, $0, 14
    nop
    nop
    addi $r13, $0, 13
    nop
    nop
    bne $r2, $r13, p2_not_13
    nop
    nop
    bne $r1, $r14, p2_add_2
    nop
    nop
    # if p2 = 13, p1 = 14
    addi $r2, $0, 14
    nop
    nop
    addi $r1, $0, 13
    nop
    nop
    j return_clear_mem_12

    p2_not_13:
    nop
    nop
    bne $r2, $r14, p2_not_13_not_14
    nop
    nop
    # p1 = 14
    j p2_add_1

    p2_not_13_not_14:
    nop
    nop
    addi $r3, $0, 12
    nop
    nop
    bne $r2, $r3, p2_add_2
    # p2 = 12
    nop
    nop
    bne $r1, $r14, p2_add_2
    # p2 = 12, p1 = 14
    nop
    nop
    addi $r2, $0, 13
    nop
    nop
    addi $r1, $0, 13
    nop
    nop
    j return_clear_mem_12

    p2_add_2:
    nop
    nop
    addi $r2, $r2, 2
    nop
    nop
    j return_clear_mem_12

endgame:
    nop
    nop
    add $r7, $0, $0
    nop
    nop
    sw $0, 7($0)
    nop
    nop
    j check_start_game