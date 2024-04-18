nop
nop
nop
nop

check_sensors:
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
nop
nop
j check_sensors

clear_mem_11:
nop
nop
add $r1, $r1, $r11
nop
nop
sw $0, 11($0)
nop
nop
j check_sensors

clear_mem_12:
nop
nop
add $r2, $r2, $r12
nop
nop
sw $0, 12($0)
nop
nop
j check_sensors