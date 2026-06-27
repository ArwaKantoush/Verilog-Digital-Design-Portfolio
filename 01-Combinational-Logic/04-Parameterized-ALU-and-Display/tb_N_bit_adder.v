module tb_N_bit_adder ();

parameter N=1;

reg [N-1:0]A_tb,B_tb;
reg [N-1:0]C_expected;
wire [N-1:0]C_dut;

N_bit_adder Dut (.A(A_tb) , .B(B_tb) , .C(C_dut));

initial begin
    A_tb=0;   B_tb=0;   C_expected=0;
    #10;

    A_tb=1;   B_tb=0;   C_expected=1;
    #10;

    A_tb=0;   B_tb=1;   C_expected=1;
    #10;

    A_tb=1;   B_tb=1;   C_expected=0;
    #10;

    $stop;
end

initial begin
    $monitor("A=%b,B=%b,dut_sum=%b,expected_sum=%b", A_tb , B_tb , C_dut , C_expected);
end

endmodule