module moore_fsm (
    input [7:0]speed_limit,car_speed,
    input [6:0]leading_distance,
    input clk,rst,
    output reg unlock_doors,accelerate_car
);
parameter min_distance = 7'd40;
parameter stop = 2'b00;
parameter accelerate = 2'b01;
parameter decelerate = 2'b10;

reg[1:0]cs,ns;

always @(posedge clk or posedge rst) begin
    if (rst) begin
        cs<=stop;
    end
    else begin
        cs<=ns;
    end
end
always @(*) begin
    case (cs)
        stop :
            if (leading_distance>=min_distance) begin
                ns=accelerate;
            end
            else begin
                ns=stop;
            end
        accelerate :
            if (leading_distance<min_distance || car_speed>speed_limit) begin
                ns=decelerate;
            end
            else begin
                ns=accelerate;
            end
        decelerate :
            if (car_speed==0) begin
                ns=stop;
            end
            else if (leading_distance>=min_distance && car_speed<speed_limit) begin
                ns=accelerate;
            end
            else begin
                ns=decelerate;
            end
        default :
            ns=stop;
    endcase
end

always @(*) begin
    case (cs)
        stop :begin
            unlock_doors=1;
            accelerate_car=0; 
        end
        accelerate :begin
            unlock_doors=0;
            accelerate_car=1;
        end
        decelerate :begin
            unlock_doors=0;
            accelerate_car=0;
        end
        default :begin
            unlock_doors=1;
            accelerate_car=0; 
        end
    endcase
end
endmodule //moore_fsm