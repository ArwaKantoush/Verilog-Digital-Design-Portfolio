module latch_async_set_clear #(parameter lat_width = 4)(
    input aset,gate,aclr,
    input [lat_width-1:0]d,
    output reg [lat_width-1:0]q
);

always @(*) begin
    if (aclr) begin
        q={lat_width{1'b0}};
    end
    else if (aset) begin
        q={lat_width{1'b1}};
    end
    else if (gate) begin
        q=d;
    end
end

endmodule //Extra1