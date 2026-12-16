
module r_ctb;
  reg clk,rst_n;
  wire [3:0]q;
  reg load;
  reg [3:0]d;
  ring_counter_4 dut(.clk(clk),.rst_n(rst_n),.q(q),.load(load),.d(d));
  always #5 clk=~clk;
  initial begin
    
    
    clk=0; rst_n=0; load=0;
	#10;
    rst_n=1; load=1; d=4'b1010;
    #10;
    load=0;
    #200;
    $finish;
  end
  initial begin
    $monitor("rst_n=%0d||q=%b",rst_n,q);
    $dumpfile("dump.vcd"); $dumpvars;
  end
endmodule
