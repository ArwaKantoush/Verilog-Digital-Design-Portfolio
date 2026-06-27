module tb_param_gray_onehot_encoder ();

reg [2:0]A_tb;
wire [6:0]B_dut;

param_gray_onehot_encoder #(.use_gray(0)) Dut (.A(A_tb) , .B(B_dut));

integer i;
initial begin
    for (i=0; i<8 ; i=i+1) begin
        A_tb=i;
        #10;
    end
    $stop;
end

initial begin
    $monitor("A=%b,dut_sum=%b", A_tb , B_dut);
end

endmodule