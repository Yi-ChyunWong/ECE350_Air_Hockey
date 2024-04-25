module test_two_pin_push_button(LED, JA);
    input [1:0] JA;
    output [1:0] LED;

    assign LED[0] = ~JA[0];
endmodule