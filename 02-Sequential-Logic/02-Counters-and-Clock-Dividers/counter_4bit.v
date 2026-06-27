module counter_4bit (
    input clk,rstn,
    output [3:0]out
);
wire [3:0]q,qn;

dff ff1 (.d(qn[0]) , .rstn(rstn) , .clk(clk) , .q(q[0]) , .qbar(qn[0]));
dff ff2 (.d(qn[1]) , .rstn(rstn) , .clk(q[0]) , .q(q[1]) , .qbar(qn[1]));
dff ff3 (.d(qn[2]) , .rstn(rstn) , .clk(q[1]) , .q(q[2]) , .qbar(qn[2]));
dff ff4 (.d(qn[3]) , .rstn(rstn) , .clk(q[2]) , .q(q[3]) , .qbar(qn[3]));

assign out[0] = qn[0];
assign out[1] = qn[1];
assign out[2] = qn[2];
assign out[3] = qn[3];

endmodule //counter_4bit