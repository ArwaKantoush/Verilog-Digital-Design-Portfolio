module schematic_logic_circuit(
    input A,B,C,
    output Y                 
);

wire w1,w2,w3,w4;

assign w1 = ~(B & C);
assign w2 = B & w1;
assign w3 = ~w1 ^ w2;
assign w4 = ~A & w2;
assign  Y = ~w4 | w3;
                                                                   
endmodule