check_start_game:    
    lw $r7, 7($0)
    bne $r7, $0, start_new_game
    j check_start_game

start_new_game:
    sw $0, 16($0)
    sw $0, 17($0)
    sw $0, 18($0)
    sw $0, 19($0)
    sw $0, 11($0)
    sw $0, 12($0)
    add $r1, $0, $0
    add $r2, $0, $0
    
check_scores:    
    addi $r15, $0, 15        
    bne $r1, $r15, check_p2_end_condition    
    j endgame

    check_p2_end_condition:
    bne $r2, $r15, check_sensors
    j endgame

check_sensors:
    lw $r11, 11($0)
    bne $r11, $0, clear_mem_11
    lw $r12, 12($0)
    bne $r12, $0, clear_mem_12
    j check_sensors

clear_mem_11:
    jal check_deuce
    jal check_p1_special
    bne $r8, $0, is_deuce_p1

    p1_add_1:
    add $r1, $r1, $r11

    return_clear_mem_11:
    sw $0, 11($0)
    j check_scores

clear_mem_12:
    jal check_deuce
    jal check_p2_special
    bne $r8, $0, is_deuce_p2

    p2_add_1:
    add $r2, $r2, $r12

    return_clear_mem_12:  
    sw $0, 12($0)
    j check_scores

check_p1_special:
    lw $r16, 16($0)
    add $r17, $0, $r16   
    jr $ra

check_p2_special:
    lw $r18, 18($0)
    add $r19, $0, $r18
    jr $ra

check_deuce:
    lw $r9, 9($0)
    add $r8, $0, $r9
    jr $ra

is_deuce_p1:
    addi $r14, $0, 14
    addi $r13, $0, 13
    bne $r17, $0, deuce_special_p1
    bne $r1, $r13, p1_add_1
    bne $r2, $r14, p1_add_1
    add $r2, $0, $r13
    j return_clear_mem_11

deuce_special_p1:
    addi $r14, $0, 14
    addi $r13, $0, 13
    bne $r1, $r13, p1_not_13
    bne $r2, $r14, p1_add_2
    addi $r1, $0, 14
    addi $r2, $0, 13
    j return_clear_mem_11

    p1_not_13:
    bne $r1, $r14, p1_not_13_not_14
    j p1_add_1

    p1_not_13_not_14:
    addi $r3, $0, 12
    bne $r1, $r3, p1_add_2
    bne $r2, $r14, p1_add_2
    addi $r1, $0, 13
    addi $r2, $0, 13
    j return_clear_mem_11

    p1_add_2:
    addi $r1, $r1, 2
    j return_clear_mem_11

is_deuce_p2:
    addi $r14, $0, 14
    addi $r13, $0, 13
    bne $r19, $0, deuce_special_p2
    bne $r2, $r13, p2_add_1
    bne $r1, $r14, p2_add_1
    add $r1, $0, $r13
    j return_clear_mem_12

deuce_special_p2:
    addi $r14, $0, 14
    addi $r13, $0, 13
    bne $r2, $r13, p2_not_13
    bne $r1, $r14, p2_add_2
    addi $r2, $0, 14
    addi $r1, $0, 13
    j return_clear_mem_12

    p2_not_13:
    bne $r2, $r14, p2_not_13_not_14
    j p2_add_1

    p2_not_13_not_14:
    addi $r3, $0, 12
    bne $r2, $r3, p2_add_2
    bne $r1, $r14, p2_add_2
    addi $r2, $0, 13
    addi $r1, $0, 13
    j return_clear_mem_12

    p2_add_2:
    addi $r2, $r2, 2
    j return_clear_mem_12

endgame:
    add $r7, $0, $0
    sw $0, 7($0)
    j check_start_game