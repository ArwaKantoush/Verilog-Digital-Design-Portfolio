module tb_parameterized_shift_reg ();
localparam LOAD_AVALUE = 2;
localparam LOAD_SVALUE = 4;
localparam  SHIFT_DIRECTION = "left" ;
localparam SHIFT_WIDTH = 8;

reg sclr,sset,shiftin,load,clk,en,aclr,aset;
reg [SHIFT_WIDTH-1:0]d,q_exp;
wire shiftout;
wire [SHIFT_WIDTH-1:0]q;

parameterized_shift_reg #(
    .load_avalue(LOAD_AVALUE),
    .load_svalue(LOAD_SVALUE),
    .shift_direction(SHIFT_DIRECTION),
    .shift_width(SHIFT_WIDTH)
    )dut(
        .sclr(sclr),
        .sset(sset),
        .shiftin(shiftin),
        .load(load),
        .clk(clk),
        .en(en),
        .aclr(aclr),
        .aset(aset),
        .d(d),
        .shiftout(shiftout),
        .q(q));

initial begin
    clk=0;
    forever begin
        #1 clk=~clk;   
    end
end

integer i;
initial begin
    d = 0; 
    q_exp = 0;
    sclr = 0; sset = 0; shiftin = 0; load = 0; en = 0; aclr = 0; aset = 0;
    @(negedge clk);
    aclr=1; aset=1;
    for ( i=0 ; i<10 ; i=i+1) begin
        sclr=$random; sset=$random; shiftin=$random; load=$random; en=$random; d=$random;
        @(posedge clk);
        #0.1;
        q_exp={SHIFT_WIDTH{1'b0}};
        @(negedge clk);
        if (q!==q_exp) begin
            $display("error1");
        end
    end

    aclr=0; aset=1;
    @(negedge clk);
    for ( i=0 ; i<10 ; i=i+1) begin
        sclr=$random; sset=$random; shiftin=$random; load=$random; en=$random; d=$random;
        @(posedge clk);
        #0.1;
        q_exp=LOAD_AVALUE;
        @(negedge clk);
        if (q!==q_exp) begin
            $display("error2");
        end
    end

    aclr=0; aset=0; sclr=1; sset=1;
    @(negedge clk);
    for ( i=0 ; i<10 ; i=i+1) begin
        shiftin=$random; load=$random; d=$random; en=$random;
        if (en) begin
            q_exp = {SHIFT_WIDTH{1'b0}};
        end
        @(negedge clk);
        if (q!==q_exp) begin
            $display("error3");
        end
    end

    aclr=0; aset=0; sclr=0; sset=1;
    @(negedge clk);
    for ( i=0 ; i<10 ; i=i+1) begin
        shiftin=$random; load=$random; d=$random; en=$random;
        if (en) begin
            q_exp = LOAD_SVALUE;
        end
        @(negedge clk);
        if (q!==q_exp) begin
            $display("error4");
        end
    end

    aclr=0; aset=0; sclr=0; sset=0; load=1;
    @(negedge clk);
    for ( i=0 ; i<10 ; i=i+1) begin
        shiftin=$random; d=$random; en=$random;
        if (en) begin
            q_exp = d;
        end
        @(negedge clk);
        if (q!==q_exp) begin
            $display("error5");
        end
    end

    aclr=0; aset=0; sclr=0; sset=0; load=0;
    @(negedge clk);
    for ( i=0 ; i<20 ; i=i+1) begin
        shiftin=$random; d=$random; en=$random;
        if (en) begin
            if (SHIFT_DIRECTION == "left") begin
                q_exp = {q_exp[SHIFT_WIDTH-2:0],shiftin};
            end
            else begin
                q_exp = {shiftin,q_exp[SHIFT_WIDTH-1:1]};
            end
        end
        @(negedge clk);
        if (q!==q_exp) begin
            $display("error6");
        end
    end
    $stop;
end

endmodule //task1_tb