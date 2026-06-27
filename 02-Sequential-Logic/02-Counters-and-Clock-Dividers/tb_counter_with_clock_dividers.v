module tb_counter_with_clock_dividers ();
reg clk,setn,div_2_exp , div_4_exp;
wire [3:0]out;
wire div_2 , div_4;

counter_with_clock_dividers dut (.clk(clk) , .setn(setn) , .out(out) , .div_2(div_2) , .div_4(div_4));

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
    for (i=0 ; i<16 ; i=i+1) begin
        div_2_exp=i[0];
        div_4_exp=i[1];
        @(negedge clk);
        if (div_2!==div_2_exp) begin
            $display("error in div_2");
        end
        else if (div_4!==div_4_exp) begin
            $display("error in div_4");
        end
    end
    $stop;
end

initial begin
    $monitor("setn=%b,out=%d,div_2=%b,div_2_exp=%b,div_4=%b,div_4_exp=%b",setn,out,div_2,div_2_exp,div_4,div_4_exp);
end
endmodule //Extra3_tb