module ring_counter_4(input clk,rst_n,load,input[3:0]d,output reg[3:0]q);
  always@(posedge clk or negedge rst_n)begin
    if(!rst_n) q<=0;
    else if (load) q<=d;
    else q<={q[2:0],q[3]};
  end
endmodule
