 module multdiv(
	data_operandA, data_operandB, 
	ctrl_MULT, ctrl_DIV, 
	clock, 
	data_result, data_exception, data_resultRDY);

    input [31:0] data_operandA, data_operandB;
    input ctrl_MULT, ctrl_DIV, clock;

    output [31:0] data_result;
    output data_exception, data_resultRDY;

    // add your code here

    wire mult_overflow, mult_ready;
    wire [3:0] mult_count;
    wire [31:0] mult_result;

    wire div_exp, div_ready;
    wire [4:0] div_count;
    wire [31:0] div_result;

    wire isMult_out, isMult_in, m_en, d_en;

    wire reg_clr;
    assign reg_clr = (ctrl_MULT & ctrl_DIV);

    t_counter_16 m_counter(mult_count, 1'b1, clock, 1'b1, ctrl_MULT);
    multiplier mult(mult_result, mult_overflow, mult_ready, data_operandA, data_operandB, clock, (ctrl_MULT), reg_clr, mult_count);

    
    t_counter_32 d_counter(div_count, 1'b1, clock, 1'b1, ctrl_DIV);
    divider div(div_result, div_exp, div_ready, data_operandA, data_operandB, clock, (ctrl_DIV), reg_clr, div_count);

    dffe_ref isMult(isMult_out, isMult_in, clock, ctrl_MULT, ctrl_DIV);
    assign isMult_in = ctrl_MULT;

    assign data_result = isMult_out ? mult_result : div_result;
    assign data_exception = isMult_out ? mult_overflow: div_exp;
    assign data_resultRDY = (isMult_out & mult_ready) | (~isMult_out & div_ready);

    // t_flip_flop m_counter_enable(m_en, (ctrl_MULT | mult_ready), clock, 1'b1, ctrl_MULT);
    // t_flip_flop d_counter_enable(d_en, (ctrl_DIV | div_ready), clock, 1'b1, ctrl_DIV);

endmodule