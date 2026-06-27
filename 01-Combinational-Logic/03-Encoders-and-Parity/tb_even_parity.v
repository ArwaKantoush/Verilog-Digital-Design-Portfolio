module tb_even_parity ();

reg [7:0]A_tb;
reg [8:0]out_with_parity_expected;
wire [8:0]out_with_parity_dut;

even_parity Dut (.A(A_tb) , .out_with_parity(out_with_parity_dut));

initial begin
    A_tb=8'b10101100;   out_with_parity_expected=9'b101011000;
    #10;

    A_tb=8'b10101101;   out_with_parity_expected=9'b101011011;
    #10;

    A_tb=8'b11111111;   out_with_parity_expected=9'b111111110;
    #10;

    A_tb=8'b00000000;   out_with_parity_expected=9'b000000000;
    #10;

    A_tb=8'b10111010;   out_with_parity_expected=9'b101110101;
    #10;

    $stop;
end

initial begin
    $monitor("A=%b,dut_sum=%b,expected_sum=%b", A_tb , out_with_parity_dut , out_with_parity_expected);
end

endmodule