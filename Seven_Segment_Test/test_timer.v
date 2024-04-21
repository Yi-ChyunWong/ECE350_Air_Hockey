module test_timer(LED, SW, clock, reset);
    input clock;
    input reset;
    input [1:0] SW;
    output reg [1:0] LED;

    wire start_count;
    multdiv_pulse pulse(start_count, SW[0], clock, 1'b1, reset);

    reg[31:0] counter = 0;
    reg continue_count = 0;

    always @(posedge clock or posedge reset) begin
        if (reset) begin
            counter <= 32'b0;
            continue_count <= 1'b0;
        end else if(start_count == 1'b1) begin
            continue_count <= 1'b1;
        end
        if (continue_count) begin
            if (counter < 32'd3000000000) begin
                counter <= counter + 1;
                LED[0] <= 1'b1; // LED on while counting
            end else begin
                continue_count <= 1'b0; // Stop counting after reaching 30 seconds
                LED[0] <= 1'b0; // LED off after counting stops
            end
        end
    end
endmodule