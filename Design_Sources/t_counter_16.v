module t_counter_16(Q, t, clk, en, clr);
    input t, clk, en, clr;
    output [3:0] Q;

    wire a01, a012;

    and and1(a01, Q[0], Q[1]);
    and and2(a012, a01, Q[2]);

    t_flip_flop tff0(Q[0], t, clk, en, clr);
    t_flip_flop tff1(Q[1], Q[0], clk, en, clr);
    t_flip_flop tff2(Q[2], a01, clk, en, clr);
    t_flip_flop tff3(Q[3], a012, clk, en, clr);
endmodule