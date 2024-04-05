module multiplier(result, overflow, ready, A, B, clk, clr, reg_clr, counter);
    input [31:0] A, B;
    input clk, clr, reg_clr;
    input [3:0] counter;
    output [31:0] result;
    output overflow, ready;

    wire write_en;
    assign write_en = 1'b1;

    wire [64:0] b_reg_out, b_reg_in;
    wire [64:0] b_reg_init;
    wire [64:0] control_out;

    wire reg_upper_all_0, reg_upper_all_1;
    wire AB_0_nums, A_is_0, B_is_0;
    wire A_is_min_num, B_is_min_num, A_is_1, B_is_1;
    wire min_times_num;

    check_min minA(A_is_min_num, A);
    check_min minB(B_is_min_num, B);
    check_1 Ais1(A_is_1, A);
    check_1 Bis1(B_is_1, B);
    
    assign A_is_0 = (~(|A));
    assign B_is_0 = (~(|B));
    assign AB_0_nums = A_is_0 | B_is_0; // return 1 if either A or B are all 0
    assign min_times_num = (A_is_min_num & (~(B_is_0 | B_is_1))) | (B_is_min_num & (~(A_is_0 | A_is_1)));

    assign b_reg_init[64:33] = 32'b0;
    assign b_reg_init[32:1] = B;
    assign b_reg_init[0] = 1'b0;
    
    assign b_reg_in = clr ? b_reg_init : control_out;

    mult_ctrl controller(control_out, b_reg_out, A);

    booth_reg_65 reg_65(b_reg_out, b_reg_in, clk, write_en, reg_clr);

    assign result = control_out[32:1];
    assign ready = &counter;

    assign reg_upper_all_1 = &control_out[64:32];
    assign reg_upper_all_0 = ~(|control_out[64:32]);
    assign overflow = (~AB_0_nums) & (min_times_num | (result[31] ^ A[31] ^ B[31]) | ~(reg_upper_all_0 | reg_upper_all_1));

endmodule