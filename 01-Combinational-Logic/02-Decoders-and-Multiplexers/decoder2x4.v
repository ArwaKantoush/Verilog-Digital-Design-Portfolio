module decoder_2x4(
    input [1:0]A,
    output [3:0]D
);

assign D = (A==2'b00)? 4'b0001 : (A==2'b01)? 4'b0010 : (A==2'b10)? 4'b0100 : 1000;

endmodule