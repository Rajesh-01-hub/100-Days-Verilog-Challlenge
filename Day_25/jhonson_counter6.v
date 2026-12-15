module jhnson_counter(input logic clr,clk,output logic [5:0]q);
  //asynchronous clr
always_ff @(posedge clk or negedge clr)begin
if(!clr) q<=6'd0;
else q<={q[4:0],~q[5]};
end
endmodule
