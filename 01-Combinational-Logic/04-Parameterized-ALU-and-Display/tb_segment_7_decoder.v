module tb_segment_7_decoder ();

parameter N=4;

reg [N-1:0]A_tb,B_tb;
reg [1:0]opcode_tb;
reg en_tb;
reg a_expected , b_expected , c_expected , d_expected , e_expected , f_expected , g_expected;
wire a_dut , b_dut , c_dut , d_dut , e_dut , f_dut , g_dut;

segment_7_decoder Dut (.A(A_tb) , .B(B_tb) , .opcode(opcode_tb) , .en(en_tb) , .a(a_dut) , 
                .b(b_dut) , .c(c_dut) , .d(d_dut) , .e(e_dut) , .f(f_dut) , .g(g_dut));

initial begin
    A_tb=4'b1100;   B_tb=4'b0011;   opcode_tb=2'b00;   en_tb=0;
    {a_expected,b_expected,c_expected,d_expected,e_expected,f_expected,g_expected}=7'b0000000;
    #10;

    A_tb=4'b1100;   B_tb=4'b0011;   opcode_tb=2'b00;   en_tb=1;
    {a_expected,b_expected,c_expected,d_expected,e_expected,f_expected,g_expected}=7'b1000111;
    #10;

    A_tb=4'b1100;   B_tb=4'b0011;   opcode_tb=2'b01;   en_tb=1;
    {a_expected,b_expected,c_expected,d_expected,e_expected,f_expected,g_expected}=7'b1111011;
    #10;

    A_tb=4'b1100;   B_tb=4'b0011;   opcode_tb=2'b10;   en_tb=1;
    {a_expected,b_expected,c_expected,d_expected,e_expected,f_expected,g_expected}=7'b1000111;
    #10;

    A_tb=4'b1100;   B_tb=4'b0011;   opcode_tb=2'b11;   en_tb=1;
    {a_expected,b_expected,c_expected,d_expected,e_expected,f_expected,g_expected}=7'b1000111;
    #10;

    $stop;
end

initial begin
    $monitor("A=%b,B=%b,opcode=%b,en=%b,dut_sum={%b,%b,%b,%b,%b,%b,%b},expected_sum={%b,%b,%b,%b,%b,%b,%b}",
    A_tb , B_tb , opcode_tb , en_tb ,
    a_dut , b_dut , c_dut , d_dut , e_dut , f_dut , g_dut ,
    a_expected , b_expected , c_expected , d_expected , e_expected , f_expected , g_expected);
end

endmodule