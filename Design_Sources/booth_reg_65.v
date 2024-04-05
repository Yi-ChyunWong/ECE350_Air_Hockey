module booth_reg_65(Q, D, clk, write_en, clr);
    input clk, write_en, clr; 
    input [64:0] D;
    output [64:0] Q;

    genvar i;
	generate
		for (i = 0; i < 65; i = i + 1) begin : gen_flip_flops
			dffe_ref dff(Q[i], D[i], clk, write_en, clr);
		end
	endgenerate
endmodule