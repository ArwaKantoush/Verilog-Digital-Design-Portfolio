module tb_demux_1to4 ();

reg D_tb;
reg [1:0]s_tb;
reg [3:0]Y_expected;
wire [3:0]Y_dut;

demux_1to4 Dut (.D(D_tb) , .s(s_tb) , .Y(Y_dut));

integer i,j;
initial begin
    for (i = 0 ; i < 4 ; i = i + 1) begin
        s_tb=i;
        for ( j = 0 ; j < 2 ; j = j + 1 ) begin
            D_tb=j;
            Y_expected=4'b0000;
            Y_expected[i]=j;
            #10;
            if (Y_expected != Y_dut) begin
                $display("error!");
                $stop;
            end
        end
    end
    $stop;
end

initial begin
    $monitor("D=%b,s=%b,dut_sum=%b,expected_sum=%b", D_tb , s_tb , Y_dut , Y_expected);
end

endmodule