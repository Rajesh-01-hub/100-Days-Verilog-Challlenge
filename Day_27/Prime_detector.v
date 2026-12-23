module prime_dectector(input [3:0]b,output p_o);

assign p_o = (b[2]&(~b[3])&b[0])|(b[0]&(~b[1])&b[2])|(b[1]&(~b[2])&(~b[3]))|((~b[2])&b[1]&b[0]) ;

endmodule

