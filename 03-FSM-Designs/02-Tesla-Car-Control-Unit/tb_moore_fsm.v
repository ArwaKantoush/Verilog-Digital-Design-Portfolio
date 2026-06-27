module tb_moore_fsm ();
parameter min_distance = 7'd40;
parameter stop = 2'b00;
parameter accelerate = 2'b01;
parameter decelerate = 2'b10;

reg [7:0]speed_limit,car_speed;
reg [6:0]leading_distance;
reg clk,rst;
reg unlock_doors_exp,accelerate_car_exp;
wire unlock_doors,accelerate_car;

moore_fsm #(
    .min_distance(min_distance) , .stop(stop) , .accelerate(accelerate) , .decelerate(decelerate)
) dut (.speed_limit(speed_limit) , .car_speed(car_speed) , .leading_distance(leading_distance) ,
.clk(clk) , .rst(rst) , .unlock_doors(unlock_doors) , .accelerate_car(accelerate_car));

initial begin
    clk=0;
    forever begin
        #1 clk=~clk;
    end
end

integer i;
initial begin
    rst = 1; unlock_doors_exp = 1; accelerate_car_exp = 0;
    speed_limit = 0; car_speed = 0; leading_distance = 0;
    @(negedge clk);
    rst=0;
    for (i = 0 ; i < 100 ; i=i+1 ) begin
        speed_limit=$random; car_speed=$random; leading_distance=$random;
        @(posedge clk);
        #0.5;
        if (dut.cs == stop) begin
                unlock_doors_exp = 1; accelerate_car_exp = 0;
            end
            else if (dut.cs == accelerate) begin
                unlock_doors_exp = 0; accelerate_car_exp = 1;
            end
            else if (dut.cs == decelerate) begin
                unlock_doors_exp = 0; accelerate_car_exp = 0;
            end
        if (unlock_doors!==unlock_doors_exp || accelerate_car!==accelerate_car_exp) begin
            $display("Error!");
        end
        @(negedge clk);
    end
    $stop;
end

initial begin
    $monitor("State: %b | Dist: %d | Spd: %d | Lmt: %d | Unlock: %b (Exp: %b) | Accel: %b (Exp: %b)", 
                dut.cs, leading_distance, car_speed, speed_limit, 
                unlock_doors, unlock_doors_exp, accelerate_car, accelerate_car_exp);
end

endmodule //moore_fsm_tb