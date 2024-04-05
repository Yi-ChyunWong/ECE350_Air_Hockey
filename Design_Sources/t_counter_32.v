module t_counter_32(Q, t, clk, en, clr);
    input t, clk, en, clr;
    output [4:0] Q;

    wire a01, a012, a0123;

    and and1(a01, Q[0], Q[1]);
    and and2(a012, a01, Q[2]);
    and and3(a0123, a012, Q[3]);

    t_flip_flop tff0(Q[0], t, clk, en, clr);
    t_flip_flop tff1(Q[1], Q[0], clk, en, clr);
    t_flip_flop tff2(Q[2], a01, clk, en, clr);
    t_flip_flop tff3(Q[3], a012, clk, en, clr);
    t_flip_flop tff4(Q[4], a0123, clk, en, clr);
endmodule