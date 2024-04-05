module mult_ctrl(out, b_reg_out, A);
    input [64:0] b_reg_out;
    input [31:0] A;
    output [64:0] out;

    wire [31:0] A_SL;
    assign A_SL = A << 1'b1;

    wire [31:0] sum_add_A, sum_add_A_SL, sum_sub_A, sum_sub_A_SL;
    wire [64:0] mux_preshift, added, added_sl, subbed, subbed_sl;

    wire c32_add_A_x, P4_add_A_x, G4_add_A_x, ovf_add_A, c32_add_A_SL_x, P4_add_A_SL_x, G4_add_A_SL_x, ovf_add_A_SL, c32_sub_A_x, P4_sub_A_x, G4_sub_A_x, ovf_sub_A, c32_sub_A_SL_x, P4_sub_A_SL_x, G4_sub_A_SL_x, ovf_sub_SL_A;

    cla adderA(b_reg_out[64:33], A, 1'b0, sum_add_A, c32_add_A_x, P4_add_A_x, G4_add_A_x, ovf_add_A);

    cla adderA_SL(b_reg_out[64:33], A_SL, 1'b0, sum_add_A_SL, c32_add_A_SL_x, P4_add_A_SL_x, G4_add_A_SL_x, ovf_add_A_SL);

    cla_sub subA(b_reg_out[64:33], A, sum_sub_A, c32_sub_A_x, P4_sub_A_x, G4_sub_A_x, ovf_sub_A);

    cla_sub subA_SL(b_reg_out[64:33], A_SL, sum_sub_A_SL, c32_sub_A_SL_x, P4_sub_A_SL_x, G4_sub_A_SL_x, ovf_sub_SL_A);

    assign added[64:33] = sum_add_A;
    assign added[32:0] = b_reg_out[32:0];

    assign added_sl[64:33] = sum_add_A_SL;
    assign added_sl[32:0] = b_reg_out[32:0];

    assign subbed[64:33] = sum_sub_A;
    assign subbed[32:0] = b_reg_out[32:0];

    assign subbed_sl[64:33] = sum_sub_A_SL;
    assign subbed_sl[32:0] = b_reg_out[32:0];


    mux_8_65 ctrl_out(mux_preshift, b_reg_out[2:0], b_reg_out, added, added, added_sl, subbed_sl, subbed, subbed, b_reg_out);

    assign out = $signed(mux_preshift) >>> 2;


endmodule