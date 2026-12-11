//Making a 1bit full adder

module full_adder(A, B, Cin, Sum, Cout);

output Sum;
output Cout;

input A;
input B;
input Cin;

assign Sum = A ^ B ^ Cin;
assign Cout = (A&B)|(B&Cin)|(A&Cin);

endmodule