module timer_30s(timer_on, timer_pulse, clock, reset, clear_timer);
    input timer_pulse, clock, reset, clear_timer;
    output timer_on;  // Ensure this is only driven here.

    reg [31:0] counter = 0;
    reg timer_active = 0;  // Use an internal register to manage state.
    
    assign timer_on = timer_active;  // Only assign output here.

    always @(posedge clock) begin
        if (reset | clear_timer) begin
            counter <= 32'b0;
            timer_active <= 1'b0;
        end else if(timer_pulse & ~timer_active) begin
            timer_active <= 1'b1;
        end
        if (timer_active) begin
            if (counter < 32'd3000000000) begin
                counter <= counter + 1;
            end else begin
                timer_active <= 1'b0; // Manage the internal state.
                counter <= 32'b0;
            end
        end
    end
endmodule
