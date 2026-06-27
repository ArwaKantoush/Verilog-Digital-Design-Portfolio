module tb_para_tff ();
parameter ff_type="tff";
reg t,rstn,clk;
wire q_golden,qbar_golden,q,qbar;

tff golden (.t(t) , .rstn(rstn) , .clk(clk) , .q(q_golden) , .qbar(qbar_golden));
parametrized_ff #(.ff_type(ff_type)) dut1 (.d(t) , .rstn(rstn) , .clk(clk) , .q(q) , .qbar(qbar));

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
    t=0;
    @(negedge clk);
    for (i = 0; i<100 ; i=i+1) begin
        t=$random;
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
    $monitor("T=%b,rstn=%b,Q_golden=%b,Qbar_golden=%b,Q=%b,Qbar=%b",t,rstn,q_golden,qbar_golden,q,qbar);
end
endmodule //para_tff_tb