module pc_plus_1(pc_add_1, curr_pc);
    input [31:0] curr_pc;
    output [31:0] pc_add_1;

    wire c32_x, P4_x, G4_x, ovf_x;

    // Add 1 from current pc and assign it to pc+1
    cla adder(curr_pc, 32'b1, 1'b0, pc_add_1, c32_x, P4_x, G4_x, ovf_x);
endmodule
