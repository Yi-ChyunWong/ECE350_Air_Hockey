module mux_8_65(out, select, in0, in1, in2, in3, in4, in5, in6, in7);
    input [2:0] select;
    input [64:0] in0, in1, in2, in3, in4, in5, in6, in7;
    output [64:0] out;

    wire [64:0] w_m0, w_m1;

    mux_4_65 m0(w_m0, select[1:0], in0, in1, in2, in3);
    mux_4_65 m1(w_m1, select[1:0], in4, in5, in6, in7);
    assign out = select[2] ? w_m1 : w_m0;

endmodule