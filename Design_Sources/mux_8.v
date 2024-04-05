module mux_8(out, select, in0, in1, in2, in3, in4, in5, in6, in7);
    input [2:0] select;
    input [31:0] in0, in1, in2, in3, in4, in5, in6, in7;
    output [31:0] out;

    wire [31:0] w_m0, w_m1;

    mux_4 m0(w_m0, select[1:0], in0, in1, in2, in3);
    mux_4 m1(w_m1, select[1:0], in4, in5, in6, in7);
    mux_2 m2(out, select[2], w_m0, w_m1);

endmodule