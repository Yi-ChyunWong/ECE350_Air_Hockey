module div_ctrl(ctrl_out, d_reg_out, V);
    input [63:0] d_reg_out;
    input [31:0] V;
    output [63:0] ctrl_out;

    wire [63:0] reg_out_sl;
    assign reg_out_sl = d_reg_out << 1'b1;

    wire [31:0] add_V, sub_V;

    wire [63:0] reg_out_add_sub;

    wire c32_a_x, P4_a_x, G4_a_x, ovf_a_x, c32_s_x, P4_s_x, G4_s_x, ovf_s_x;


    cla adder(reg_out_sl[63:32], V, 1'b0, add_V, c32_a_x, P4_a_x, G4_a_x, ovf_a_x);
    cla_sub sub(reg_out_sl[63:32], V, sub_V, c32_s_x, P4_s_x, G4_s_x, ovf_s_x);

    assign reg_out_add_sub[63:32] = d_reg_out[63] ? add_V : sub_V;
    assign reg_out_add_sub[31:0] = reg_out_sl[31:0];

    assign ctrl_out[63:1] = reg_out_add_sub[63:1];
    assign ctrl_out[0] = reg_out_add_sub[63] ? 1'b0 : 1'b1;

endmodule