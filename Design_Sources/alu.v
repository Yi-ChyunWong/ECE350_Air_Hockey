module alu(data_operandA, data_operandB, ctrl_ALUopcode, ctrl_shiftamt, data_result, isNotEqual, isLessThan, overflow);
        
    input [31:0] data_operandA, data_operandB;
    input [4:0] ctrl_ALUopcode, ctrl_shiftamt;

    output [31:0] data_result;
    output isNotEqual, isLessThan, overflow;

    // add your code here:

    wire [31:0] r_add, r_sub, r_and, r_or, r_sll, r_sra;
    wire ovf_add, ovf_sub;
    wire c32_add_x, P4_add_x, G4_add_x, c32_sub_x, P4_sub_x, G4_sub_x;
    wire less_1, less_2;

    mux_8 decoder(data_result, ctrl_ALUopcode[2:0], r_add, r_sub, r_and, r_or, r_sll, r_sra, 32'b0, 32'b0);

    cla cla_add(data_operandA, data_operandB, 1'b0, r_add, c32_add_x, P4_add_x, G4_add_x, ovf_add);

    cla_sub cla_subtract(data_operandA, data_operandB, r_sub, c32_sub_x, P4_sub_x, G4_sub_x, ovf_sub);

    bitwise_and_32 AandB(data_operandA, data_operandB, r_and);

    bitwise_or_32 AorB(data_operandA, data_operandB, r_or);

    shift_left_logical sll(data_operandA, ctrl_shiftamt, r_sll);

    shift_right_arithmetic sra(data_operandA, ctrl_shiftamt, r_sra);

    or isNotEqual_or(isNotEqual, data_result[0], data_result[1], data_result[2], data_result[3], data_result[4], data_result[5], data_result[6], data_result[7], data_result[8], data_result[9], data_result[10], data_result[11], data_result[12], data_result[13], data_result[14], data_result[15], data_result[16], data_result[17], data_result[18], data_result[19], data_result[20], data_result[21], data_result[22], data_result[23], data_result[24], data_result[25], data_result[26], data_result[27], data_result[28], data_result[29], data_result[30], data_result[31]);

    wire overflow_n, res31_n;

//    assign overflow = ctrl_ALUopcode[0] ? ovf_sub : ovf_add;
    assign overflow = 0;


    not res31_not(res31_n, data_result[31]);
    not overflow_not(overflow_n, overflow);
    and isLess_and1(less_1, overflow, res31_n);
    and isLess_and2(less_2, overflow_n, data_result[31]);
    or isLessThan_or(isLessThan, less_1, less_2);

endmodule