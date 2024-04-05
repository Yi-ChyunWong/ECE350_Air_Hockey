module reg_32(Q, D, clk, write_en, clr);
    input clk, write_en, clr; 
    input [31:0] D;
    output [31:0] Q;

    genvar i;
	generate
		for (i = 0; i < 32; i = i + 1) begin : gen_flip_flops
			dffe_ref dff(Q[i], D[i], clk, write_en, clr);
		end
	endgenerate
endmodule