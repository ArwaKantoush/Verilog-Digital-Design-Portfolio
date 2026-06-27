module parameterized_shift_reg #(
    parameter load_avalue = 1,
    parameter shift_direction = "left",
    parameter  load_svalue = 1,
    parameter shift_width = 8)
    (
    input sclr,sset,shiftin,load,clk,en,aclr,aset,
    input [shift_width-1:0]d,
    output reg shiftout,
    output reg [shift_width-1:0]q
);

always @(posedge clk or posedge aclr or posedge aset) begin
    shiftout <= 1'b0;
    if(aclr)begin
        q <= {shift_width{1'b0}};
    end
    else if (aset) begin
        q <= load_avalue;
    end
    else if (en) begin
        if (sclr) begin
            q <= {shift_width{1'b0}};
        end
        else if (sset) begin
            q <= load_svalue;
        end
        else if (load) begin
            q <= d;
        end
        else begin
            if (shift_direction == "left") begin
                shiftout <= q[shift_width-1];
                q <= {q[shift_width-2:0],shiftin};
            end
            else begin
                shiftout <= q[0];
                q <= {shiftin,q[shift_width-1:1]};
            end
        end
    end
end   
endmodule //task1