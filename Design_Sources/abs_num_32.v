module abs_num_32(abs, num);
    input [31:0] num;
    output [31:0] abs;

    wire [31:0] sub_res;
    wire c32_x, P4_x, G4_x, ovf_x;

    cla_sub sub(32'b0, num, sub_res, c32_x, P4_x, G4_x, ovf_x);

    assign abs = num[31] ? sub_res : num;

endmodule