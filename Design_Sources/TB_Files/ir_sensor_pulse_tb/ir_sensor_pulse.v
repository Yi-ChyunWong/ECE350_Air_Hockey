module ir_sensor_pulse(pulse_out, ir_receiver, clk, en, clr);
    input ir_receiver, clk, en, clr;
    output pulse_out;

    multdiv_pulse md_pulse(pulse_out, ~ir_receiver, clk, en, clr);
endmodule