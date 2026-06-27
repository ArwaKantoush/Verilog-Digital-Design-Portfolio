module tb_behavioral_counter_4bit ();
reg clk,setn;
wire [3:0]out1,out2;

behavioral_counter_4bit dut1 (.clk(clk) , .setn(setn) , .out(out1));
counter_4bit dut2 (.clk(clk) , .rstn(setn) , .out(out2));

initial begin
    clk=0;
    forever begin
        #1 clk=~clk;   
    end
end

integer i;
initial begin
    setn=0;
    @(negedge clk);
    setn=1;
    for (i=0 ; i<100 ; i=i+1) begin
        @(negedge clk);
        if (out1!==out2) begin
            $display("error");
        end
    end
    $stop;
end
initial begin
   $monitor("setn=%b,out1=%d,out2=%d",setn,out1,out2); 
end

endmodule //Extra2_tb