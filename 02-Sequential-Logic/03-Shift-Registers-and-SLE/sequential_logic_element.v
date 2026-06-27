module sequential_logic_element (
    input d,clk,en,aln,adn,sln,sd,lat,
    output reg q
);
reg q_ff,q_lat;

always @(posedge clk or negedge aln) begin
    if(~aln)begin
        q_ff<=!adn;
    end
    else if (en) begin
        if(~sln)begin
            q_ff<=sd;
        end
        else begin
            q_ff<=d;
        end
    end
end

always @(*) begin
    if(~aln)begin
        q_lat=!adn;
    end
    else if (clk & en) begin
        if(~sln)begin
            q_lat=sd;
        end
        else begin
            q_lat=d;
        end
    end
end

always @(*) begin
    if (lat) begin
        q=q_lat;
    end
    else begin
        q=q_ff;
    end
end

endmodule //task2