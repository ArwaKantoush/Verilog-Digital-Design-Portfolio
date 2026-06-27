module behavioral_counter_4bit (
    input clk,setn,
    output reg [3:0]out
);

always @(posedge clk or negedge setn) begin
    if (~setn) begin
        out <= {4{1'b1}};
    end
    else begin
        out <= out + 1;
    end
end

endmodule //Extra2