module tb_BCD ();

reg [9:0]D_tb;
reg [3:0]Y_expected;
wire [3:0]Y_dut;

BCD Dut (.D(D_tb) , .Y(Y_dut));

initial begin
    D_tb=10'b0000001000;   Y_expected=4'b0011;
    #10;

    D_tb=10'b0001000000;   Y_expected=4'b0110;
    #10;

    D_tb=10'b1000000000;   Y_expected=4'b1001;
    #10;

    D_tb=10'b0100000000;   Y_expected=4'b1000;
    #10;

    D_tb=10'b0100001000;   Y_expected=4'b0000;
    #10;

    $stop;
end

initial begin
    $monitor("D=%b,dut_sum=%b,expected_sum=%b", D_tb , Y_dut , Y_expected);
end

endmodule