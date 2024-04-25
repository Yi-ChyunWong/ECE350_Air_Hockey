module test_ir(LED, JB);
    output [1:0] LED;
    input [1:0] JB;

    assign LED = JB;

endmodule