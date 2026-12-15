module jhnson_counter_tb;
logic clr,clk;
logic [5:0]q;
hnson_counter dut(.clk(clk),.clr(clr),.q(q));
always #5 clk=~clk;
initial begin
clk=0;clr=0;
#10;
clr=1;#10;
#200;
$finish;
end
initial begin
$monitor("clr=%b||q=%b",clr,q);
end
endmodule
