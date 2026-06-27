module tb_priority_encoder ();

reg [3:0]x_tb;
reg [1:0]y_expected;
wire [1:0]y_dut;

priority_encoder Dut (.x(x_tb) , .y(y_dut));

initial begin
    x_tb=4'b1010;    y_expected=2'b11;
    #10;

    x_tb=4'b0101;    y_expected=2'b10;
    #10;

    x_tb=4'b0011;    y_expected=2'b01;
    #10;

    x_tb=4'b0001;    y_expected=2'b00;
    #10;

    x_tb=4'b0000;    y_expected=2'b00;
    #10;

    $stop;
end

initial begin
    $monitor("x=%b , dut_sum=%b , expected_sum=%b", x_tb , y_dut , y_expected);
end

endmodule //priority_encoder_tb