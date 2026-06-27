module parametrized_ff #(parameter ff_type="tff")(
    input d,rstn,clk,
    output reg q,qbar
);

always @(posedge clk or negedge rstn) begin
    if (~rstn) begin
        q<=0;
        qbar<=1;
    end
    else begin
        if (ff_type == "dff") begin
            q<=d;
            qbar<=~d;
        end
        else begin
            if(d)begin
            q<=~q;
            qbar<=~qbar;
        end
        end
    end
end

endmodule //parametrized_ff