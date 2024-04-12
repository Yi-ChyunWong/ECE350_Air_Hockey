module double_digit_converter(out_digit_1, out_digit_0, num);
    input [3:0] num;
    output reg [3:0] out_digit_0, out_digit_1;

    always begin
        if (num < 10) begin
            out_digit_0 = num;
            out_digit_1 = 4'b0;
        end else begin
            out_digit_0 = num % 10;
            out_digit_1 = num / 10;
        end
    end

endmodule