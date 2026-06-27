module demux_1to4 (
    input D,
    input [1:0]s,
    output reg [3:0]Y
);
always @(*) begin
    Y = 4'b0000;
    case (s)
        2'b00 : Y[0] = D ;
        2'b01 : Y[1] = D ;
        2'b10 : Y[2] = D ;
        2'b11 : Y[3] = D ;
        default: Y = 4'b0000;
    endcase
end
endmodule