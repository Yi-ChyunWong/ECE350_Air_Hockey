module t_flip_flop (q, t, clk, en, clr);
    input t, clk, en, clr;
    output q;

    wire a1, a2, o1;

    and and1(a1, ~t, q);
    and and2(a2, t, ~q);
    or or1(o1, a1, a2);

    dffe_ref dff(q, o1, clk, en, clr);
endmodule