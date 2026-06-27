module tff (
    input t,rstn,clk,
    output reg q,qbar
);

always @(posedge clk or negedge rstn) begin
    if(~rstn)begin
        q<=0;
        qbar<=1;
    end
    else begin
        if(t)begin
            q<=~q;
            qbar<=~qbar;
        end
    end
end

endmodule //tff