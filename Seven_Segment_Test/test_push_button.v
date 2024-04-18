module test_push_button(LED, JB);
    input[1:0] JB;
    output LED;

    assign LED = JB[0];
endmodule