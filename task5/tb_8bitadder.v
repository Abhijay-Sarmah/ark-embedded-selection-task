//To test the 8bitadder made before

`timescale 1ns/1ps
module testbench;

reg [7:0] a;
reg [7:0] b;
reg cin;

wire [7:0] sum;
wire cout;

reg [8:0] expected;   // 9 bits so that the carry is not lost
integer errors;
integer i;

eight_adder DUT(.a(a), .b(b), .cin(cin), .sum(sum), .cout(cout));

initial
begin
    $dumpfile("tb_8bitadder.vcd");
    $dumpvars(0, testbench);
    errors = 0;

//what if 0 was given as input
    a = 8'd0; b = 8'd0; cin = 1'b0;
    #10;
    expected = a + b + cin;
    if ({cout, sum} !== expected) begin
        $display("Failure, %0d + %0d + %0d gave %0d != %0d", a, b, cin, {cout, sum}, expected);
        errors = errors + 1;
    end
    else
        $display("Success  %0d + %0d + %0d = %0d", a, b, cin, {cout, sum});

//critical case where it is full        
    a = 8'd255; b = 8'd1; cin = 1'b0;
    #10;
    expected = a + b + cin;
    if ({cout, sum} !== expected) begin
        $display("Failure, %0d + %0d + %0d gave %0d != %0d", a, b, cin, {cout, sum}, expected);
        errors = errors + 1;
    end
    else
        $display("Success %0d + %0d + %0d = %0d", a, b, cin, {cout, sum});

//Using $random learnt over here so that can get a few more cases
    for (i = 0; i < 5; i = i + 1)
    begin
        a = $random; b = $random; cin = $random;
        #10;
        expected = a + b + cin;
        if ({cout, sum} !== expected) begin
            $display("Failure, %0d + %0d + %0d gave %0d != %0d", a, b, cin, {cout, sum}, expected);
            errors = errors + 1;
        end
        else
            $display("Success %0d + %0d + %0d = %0d", a, b, cin, {cout, sum});
    end

    if (errors == 0) $display("ALL TESTS PASSED");
    else             $display("%0d TESTS FAILED", errors);
    $finish;
end

endmodule


