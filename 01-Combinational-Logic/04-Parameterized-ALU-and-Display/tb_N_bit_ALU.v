module tb_N_bit_ALU ();

parameter N=4;

reg [N-1:0]A_tb,B_tb;
reg [1:0]opcode_tb;
reg [N-1:0]result_expected;
wire [N-1:0]result_dut;

N_bit_ALU Dut (.A(A_tb) , .B(B_tb) , .opcode(opcode_tb) , .result(result_dut));

initial begin
    A_tb=4'b1100;   B_tb=4'b0011;   opcode_tb=2'b00;   result_expected=4'b1111;
    #10;

    A_tb=4'b1100;   B_tb=4'b0011;   opcode_tb=2'b01;   result_expected=4'b1001;
    #10;

    A_tb=4'b1100;   B_tb=4'b0011;   opcode_tb=2'b10;   result_expected=4'b1111;
    #10;

    A_tb=4'b1100;   B_tb=4'b0011;   opcode_tb=2'b11;   result_expected=4'b1111;
    #10;

    A_tb=4'b1010;   B_tb=4'b0011;   opcode_tb=2'b11;   result_expected=4'b1001;
    #10;

    $stop;
end

initial begin
    $monitor("A=%b,B=%b,opcode=%b,dut_sum=%b,expected_sum=%b", A_tb , B_tb , opcode_tb ,result_dut , result_expected);
end

endmodule