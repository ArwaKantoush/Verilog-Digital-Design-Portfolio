module tb_sequential_logic_element ();
reg d,clk,en,aln,adn,sln,sd,lat;
wire q;

sequential_logic_element dut (.d(d) , .clk(clk) , .en(en) , .aln(aln) , .adn(adn) , .sln(sln) , .sd(sd) , .lat(lat) ,.q(q));

initial begin
    clk=0;
    forever begin
        #5 clk=~clk;   
    end
end

integer i;
initial begin
    d=0; en=1; aln=0; adn=1; sln=1; sd=0; lat=0;
    @(negedge clk);
    aln=1;
    lat=0;
    for ( i=0 ; i<100 ; i=i+1) begin
        d=$random; en=$random; adn=$random; sln=$random; sd=$random;
        @(negedge clk);
    end
    lat=1;
    for ( i=0 ; i<100 ; i=i+1) begin
        d=$random; en=$random; adn=$random; sln=$random; sd=$random;
        #3;
        @(negedge clk);
    end
end
initial begin
   $monitor("D=%b,En=%b,ALn=%b,ADn=%b,SLn=%b,SD=%b,LAT=%b,Q=%b",d,en,aln,adn,sln,sd,lat,q); 
end

endmodule //task2_tb