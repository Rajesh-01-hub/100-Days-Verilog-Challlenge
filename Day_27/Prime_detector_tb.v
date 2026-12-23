`timescale 1ns/1ps
module tb;
reg [3:0]b;
wire p_o;
integer unsigned i;
prime_dectector dut(.b(b),.p_o(p_o));
initial begin
for(i=0;i<16;i=i+1) begin
b=i;#1;
$display("b=%0h||p_o=%0b",b,p_o);
end
$finish;
end
endmodule
