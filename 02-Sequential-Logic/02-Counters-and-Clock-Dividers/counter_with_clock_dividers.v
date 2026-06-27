module counter_with_clock_dividers (
    input clk,setn,
    output [3:0]out,
    output div_2 , div_4
);

behavioral_counter_4bit dut (.clk(clk) , .setn(setn) , .out(out));

    assign div_2 = out[0];
    assign div_4 = out[1];

endmodule //Extra3