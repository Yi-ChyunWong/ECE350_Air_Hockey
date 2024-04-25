module test_sd_card(LED, SW);
    input [1:0] SW;
    output [1:0] LED;

    assign LED = SW;
endmodule