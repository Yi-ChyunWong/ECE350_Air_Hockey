module test_three_way_toggle(LED, JA);
    output[1:0] LED;
    input [1:0] JA;

    assign LED = ~{JA[0], JA[1]};
endmodule