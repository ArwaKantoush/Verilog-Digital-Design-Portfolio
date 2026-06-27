module data_latch_active_low_clr (
    input clr,d,g,
    output reg q
);

always @(*) begin
    if(~clr)begin
        q<=0;
    end
    else begin
        if (g) begin
            q<=d;
        end
    end
end

endmodule //Clr