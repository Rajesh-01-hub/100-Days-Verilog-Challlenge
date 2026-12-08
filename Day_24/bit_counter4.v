module bit_count4(input rst,clk,start,input[3:0]data,output reg busy,done,output reg[2:0]result);

localparam IDLE=1'b0;
localparam BUSY=1'b1;

reg  state;
reg [3:0]s_r;
reg [2:0]acc;
reg[1:0]cnt;

wire cur_b = s_r[0];
wire bit_o= (cur_b==1'b1);
wire [2:0]next_acc=acc+(bit_o?3'd1:3'd0);

always@(posedge clk or posedge rst)begin
if(rst) begin
s_r<=4'd0;
acc<=3'd0;
busy<=1'b0;
done<=1'b0;
result<=3'd0;
state<=IDLE;
cnt<=2'd0;
end
else begin
done<=0;
case(state) 
IDLE: begin
busy<=0;
if(start) begin
s_r<=data;
acc<=3'd0;
cnt<=2'd0;
state<=BUSY;
busy<=1'b1;
end
end
BUSY : begin

acc<=next_acc;
s_r<=(s_r>>1);

if(cnt==2'd3) begin

result <= next_acc;
done <= 1'b1;
busy<= 1'b0;
cnt <= 2'd0;
state<=IDLE;

end
else begin
cnt<=cnt+2'b1;
state<=BUSY;
busy<=1'b1;
end
end
default : begin
state<=IDLE;
busy<=1'b0;
end
endcase
end
end

endmodule
