module tb_data_latch_active_low_clr ();
reg clr_tb,d_tb,g_tb;
wire q_tb;

data_latch_active_low_clr dut (.clr(clr_tb) , .d(d_tb) , .g(g_tb) , .q(q_tb));

integer i;
initial begin
    for (i = 0; i<100 ; i=i+1 ) begin
        clr_tb=$random;
        d_tb=$random;
        g_tb=$random;
        #1;        
    end
    $stop;
end

initial begin
    $monitor("CLR=%b,D=%b,G=%b,Q=%b",clr_tb,d_tb,g_tb,q_tb);
end

endmodule //CLR_tb