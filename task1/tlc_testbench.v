//to test tlc.v

`timescale 1ns/1ps
module tb_tlc;
    reg clk = 0, rst = 1;
    wire [2:0] main, side;
    tlc dut (.clk(clk), .rst(rst), .main(main), .side(side));

    always #5 clk = ~clk;                  // 10 ns clock

    initial begin
        $dumpfile("tlc.vcd");
        $dumpvars(0, tb_tlc);
        #12  rst = 0;                      // release reset
        #400 rst = 1; #20 rst = 0;         // reset mid-run: should return to main green
        #200 $finish;
    end
endmodule
