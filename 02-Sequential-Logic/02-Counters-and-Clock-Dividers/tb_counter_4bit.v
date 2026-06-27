module tb_counter_4bit ();
reg clk,rstn;
wire [3:0]out;

counter_4bit dut (.clk(clk) , .rstn(rstn) , .out(out));

initial begin
    clk=0;
    forever begin
        #1 clk<=~clk;
    end
end

integer i;
initial begin
    rstn=0;
    @(negedge clk);
    rstn=1;
    @(negedge clk);
    for (i = 0; i<100 ; i=i+1 ) begin
        rstn=$random;
        @(negedge clk);
    end
    $stop;
end

endmodule //counter_4bit_tb