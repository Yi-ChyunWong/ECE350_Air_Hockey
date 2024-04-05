module check_min(is_min, num);
    input [31:0] num;
    output is_min;
    wire lower_all_0;

    assign lower_all_0 = ~(|num[30:0]);
    assign is_min = lower_all_0 & num[31];
endmodule