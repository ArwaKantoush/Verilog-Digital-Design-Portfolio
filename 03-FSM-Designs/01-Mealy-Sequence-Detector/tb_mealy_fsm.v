module tb_mealy_fsm ();
parameter s0 = 2'b00;
parameter s1 = 2'b01;
parameter s2 = 2'b10;
parameter s3 = 2'b11;

reg in,clk,rst,y_exp;
reg [1:0]sum;
wire y;

mealy_fsm #(
    .s0(s0) , .s1(s1) , .s2(s2) , .s3(s3)  
    ) dut (.in(in) , .clk(clk) , .rst(rst) , .y(y));

initial begin
    clk=0;
    forever begin
        #1 clk=~clk;
    end
end

integer i;
initial begin
    in = 1'b0; rst = 1'b1; sum = 2'b00; y_exp = 1'b0;
    @(negedge clk);
    rst = 0;
    for (i = 0 ;i < 100 ;i = i + 1) begin
        in=$random%2;
        @(negedge clk);
        if(in)begin
            sum = sum + 1;
        end
        if(sum==2'b11)begin
            y_exp = 1;
            sum = 2'b00;
        end
        else begin
            y_exp = 0;
        end
        if (y!==y_exp) begin
            $display("Error!");
        end
        @(posedge clk);
    end
    $stop;
end

initial begin
    $monitor("In=%b,Y=%b,Y_Exp=%b",in,y,y_exp);
end

endmodule //mealy_fsm_tb