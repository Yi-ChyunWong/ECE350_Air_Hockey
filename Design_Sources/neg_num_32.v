module neg_num_32(neg, num);
    input [31:0] num;
    output [31:0] neg;

    wire [31:0] negate;
    wire c32_x, P4_x, G4_x, ovf_x;

    cla_sub sub(32'b0, num, negate, c32_x, P4_x, G4_x, ovf_x);

    assign neg = num[31] ? num : negate;
endmodule