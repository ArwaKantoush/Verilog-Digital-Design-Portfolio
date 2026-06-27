module tb_latch_async_set_clear ();
localparam LAT_WIDTH =4;

reg aset,gate,aclr;
reg [LAT_WIDTH-1:0]d,q_exp;
wire [LAT_WIDTH-1:0]q;

latch_async_set_clear #(.lat_width(LAT_WIDTH)) dut (.aset(aset) , .gate(gate) , .aclr(aclr) , .d(d) , .q(q));

integer i;
initial begin
    aset=0; gate=0; aclr=0; d=0;
    #1;
    for ( i=0 ; i<100 ; i=i+1) begin
        aset=$random; gate=$random; aclr=$random; d=$random;
        if(aclr)begin
            q_exp={LAT_WIDTH{1'b0}};
        end
        else if (aset) begin
            q_exp={LAT_WIDTH{1'b1}};
        end
        else if (gate) begin
            q_exp=d;
        end
        #1;
        if (q!==q_exp) begin
            $display("error");
        end
    end
    $stop;
end

initial begin
    $monitor("aclr=%b,aset=%b,gate=%b,d=%b,q_exp=%b,q=%b",aclr,aset,gate,d,q_exp,q);
end

endmodule //Extra1_tb