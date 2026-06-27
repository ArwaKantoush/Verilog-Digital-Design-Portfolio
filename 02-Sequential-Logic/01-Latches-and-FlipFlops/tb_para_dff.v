module tb_para_dff ();
parameter ff_type="dff";
reg d,rstn,clk;
wire q_golden,qbar_golden,q,qbar;

dff golden (.d(d) , .rstn(rstn) , .clk(clk) , .q(q_golden) , .qbar(qbar_golden));
parametrized_ff #(.ff_type(ff_type)) dut1 (.d(d) , .rstn(rstn) , .clk(clk) , .q(q) , .qbar(qbar));

integer i;
initial begin
    clk=1;
    forever begin
        #1 clk<=~clk;
    end
end
initial begin
    rstn=0;
    @(negedge clk);
    rstn=1;
    d=0;
    @(negedge clk);
    for (i = 0; i<100 ; i=i+1) begin
        d=$random;
        rstn=$random;
        @(negedge clk);
        if (q!==q_golden || qbar !== qbar_golden) begin
            $display("Error!");
            $stop;
        end
    end
    $stop;
end

initial begin
    $monitor("D=%b,rstn=%b,Q_golden=%b,Qbar_golden=%b,Q=%b,Qbar=%b",d,rstn,q_golden,qbar_golden,q,qbar);
end
endmodule //para_dff_tb