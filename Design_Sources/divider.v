module divider(result, exception, ready, A, V, clk, clr, reg_clr, counter);
    input [31:0] A, V;
    input [4:0] counter;
    input clk, clr, reg_clr;

    output [31:0] result;
    output exception, ready;

    wire write_en;
    assign write_en = 1'b1;

    wire [63:0] d_reg_init, d_reg_out, d_reg_in;
    wire [63:0] control_out;

    wire [63:0] res_last_step;
    wire[31:0] res_neg_quotient, res_pos_quotient;
    wire [31:0] res_sign_check;
    wire [31:0] last_add;
    wire c32_x, P4_x, G4_x, ovf_x;

    wire A_is_0, V_is_0;
    assign A_is_0 = ~(|A);
    assign V_is_0 = ~(|V); 

    wire [31:0] abs_A, abs_V;
    abs_num_32 absA(abs_A, A);
    abs_num_32 absV(abs_V, V);

    assign d_reg_init[63:32] = 32'b0;
    assign d_reg_init[31:0] = abs_A;

    assign d_reg_in = clr ? d_reg_init : control_out;

    div_reg_64 reg_64(d_reg_out, d_reg_in, clk, write_en, reg_clr);
    div_ctrl controller(control_out, d_reg_out, abs_V);

    cla last_step_add(control_out[63:32], abs_V, 1'b0, last_add, c32_x, P4_x, G4_x, ovf_x);

    assign res_last_step[63:32] = control_out[63] ? last_add : control_out[63:32];
    assign res_last_step[31:0] = control_out[31:0];
    
    neg_num_32 neg_q(res_neg_quotient, res_last_step[31:0]);
    abs_num_32 pos_q(res_pos_quotient, res_last_step[31:0]);

    assign res_sign_check = (A[31] ^ V[31]) ? res_neg_quotient : res_pos_quotient;

    assign result = V_is_0 ? 32'b0 : res_sign_check;
    assign ready = &counter;

    assign exception = V_is_0;
endmodule