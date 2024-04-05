module check_1(is_1, num);
    input [31:0] num;
    output is_1;
    wire upper_all_0;

    assign upper_all_0 = ~(|num[31:1]);
    assign is_1 = upper_all_0 & num[0];
endmodule