`timescale 1 ns / 100 ps
module ir_sensor_pulse_tb;
    reg clk, signal;
    wire pulse_out;

    ir_sensor_pulse pulse(pulse_out, signal, clk, 1'b1, 1'b0);

    initial begin
        clk = 0;
        signal = 1;
        #620;
        $finish;
    end

    always
        #10 clk = ~clk;
        
    always
        #100 signal = ~signal;

    always @(clk) begin
        #1;
        $display("clk:%b, signal:%b => pulse_out:%b", clk, signal, pulse_out);
    end

    initial begin
        $dumpfile("ir_sensor_pulse.vcd");
        $dumpvars(0, ir_sensor_pulse_tb);
    end
endmodule