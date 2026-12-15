module fsm_mealy_1101(
input clk,reset,
input data,
output detected
);
reg[1:0]state,next;
localparam s0=2'd0;
localparam s1=2'd1;
localparam s2=2'd2;
localparam s3=2'd3;
always@(posedge clk)begin
if (reset)
	state<=s0;
else
	state<=next;
end
always@(*)begin
	case(state)
		s0:next=data?s1:s0;
		s1:next=data?s2:s1;
		s2:next=data?s3:s0;
		s3:next=data?s1:s2;
		default next=s3;
	endcase
end
assign detected= (state==s3)&data;
endmodule

