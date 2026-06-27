module mealy_fsm (
    input in,clk,rst,
    output reg y
);
parameter s0 = 2'b00;
parameter s1 = 2'b01;
parameter s2 = 2'b10;
parameter s3 = 2'b11;

reg [1:0]cs,ns;

always @(posedge clk or posedge rst) begin
    if (rst) begin
        cs<=s0;
    end
    else begin
        cs<=ns;
    end
end

always @(*) begin
    case (cs)
        s0: if (in) begin
                ns=s1;
            end
            else begin
                ns=s0;
            end
        s1: if (in) begin
                ns=s2;
            end
            else begin
                ns=s1;
            end
        s2: if (in) begin
                ns=s3;
            end
            else begin
                ns=s2;
            end
        s3: if (in) begin
                ns=s1;
            end
            else begin
                ns=s0;
            end
        default:ns=s0; 
    endcase
end

always @(*) begin
    y=(cs==s2 && in==1)?1'b1:1'b0;
end

endmodule //mealy_fsm