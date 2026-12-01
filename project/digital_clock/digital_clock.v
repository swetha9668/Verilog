module digital_clock(
  input clk,rst,
  output reg [5:0]sec,min
);

always @(posedge clk or posedge rst)begin
	if(rst)begin
		sec<=0;
		min<=0;
	end
	else begin
	if(sec==59)begin
		  sec<=0;
		  if(min==59)
			  min<=0;
		  else
			  min<=min+1;
	  end
	  else
		  sec<=sec+1;
  end
  end
endmodule


