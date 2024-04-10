nop
nop
nop
nop

check_sensor_1:
lw $r5, 11($0)
nop
nop
bne $r5, $0, clear_mem
nop
nop
addi $r4, $0, 1
nop
nop
j check_sensor_1

clear_mem:
nop
nop
add $r1, $r1, $r5
nop
nop
sw $0, 11($0)
nop
nop
sub $r4, $r4, $r4
nop
nop
j check_sensor_1