module multdiv_pulse(pulse_out, multdiv_signal_in, clk, en, clr);
    input multdiv_signal_in, clk, en, clr;
    output pulse_out;

    wire dff_out;
    
    dffe_ref dff(dff_out, multdiv_signal_in, clk, en, clr);

    assign pulse_out = ((multdiv_signal_in) & (~dff_out));

endmodule