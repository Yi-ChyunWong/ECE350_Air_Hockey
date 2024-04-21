module timer_30s(timer_on, timer_pulse, clock, reset);
    input timer_pulse, clock, reset;
    output reg timer_on;

    reg [31:0] counter = 0;
    
    always @(posedge clock) begin
        if (reset) begin
            counter <= 32'b0;
            timer_on <= 1'b0;
        end else if(timer_pulse & ~timer_on) begin
            timer_on <= 1'b1;
        end
        if (timer_on) begin
            if (counter < 32'd3000000000) begin
                counter <= counter + 1;
            end else begin
                timer_on <= 1'b0; // Stop counting after reaching 30 seconds
            end
        end
    end
endmodule