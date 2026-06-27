module N_bit_ALU #(parameter N = 4) (
    input [N-1:0] A,B,
    input [1:0] opcode,
    output reg  [N-1:0] result
);

wire [N-1:0]adder_out;
N_bit_adder #(.N(N)) add(.A(A) , .B(B) , .C(adder_out));

always @(*) begin
    
    case (opcode)

        2'b00 : result = adder_out;
        2'b01 : result = A - B;
        2'b10 : result = A | B;
        2'b11 : result = A ^ B;
        default : result = 0;
            
        
    endcase

end

endmodule