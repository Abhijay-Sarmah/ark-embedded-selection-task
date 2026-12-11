//to make a moore fsm to conduct main and side street traffic

`timescale 1ns/1ps

module tlc(clk, rst, main, side);

input clk, rst;

output reg [2:0] main, side;

parameter red = 3'b100, yellow = 3'b010, green = 3'b001;
parameter tgreen = 5, tyellow = 2;
parameter main_green = 2'd0, main_yellow = 2'd1, side_green = 2'd2, side_yellow = 2'd3;

reg [1:0] pstate, nstate;
reg [2:0] timer;

// the main helm controlling timer, reset and state transition
always @(posedge clk)

begin
    if (rst) begin  //if reset, goes back to main_green state
        pstate <= main_green;
        timer <= 0;
    end
    else begin

        if (nstate != pstate) timer <= 0;
        else timer <= timer + 1;
        pstate <= nstate;
    end
end

//checking timer and state to tell the next one
always @(*) begin
    nstate=pstate; //default val else a rst may cause a latch or stale val
    case(pstate)
    main_green: if (timer == tgreen-1) nstate = main_yellow;
    main_yellow: if (timer == tyellow-1) nstate = side_green;
    side_green: if (timer == tgreen-1) nstate = side_yellow;
    side_yellow: if (timer == tyellow-1) nstate = main_green;
    default: nstate = main_green;
    endcase
end
// -1 addded in above code as by logic, tgreen should be duration of green, 
// without -1 it comes as tgreen+1

// updating the value for the output
always @(*) begin
    case(pstate)
    main_green: begin main = green; side = red; end
    main_yellow: begin main = yellow; side = red; end
    side_green: begin main = red; side = green; end
    side_yellow: begin main = red; side = yellow; end
    default: begin main = green; side = red; end
    endcase

end
endmodule

    
