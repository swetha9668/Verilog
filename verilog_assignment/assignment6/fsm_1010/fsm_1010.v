module fsm_1010(
input clk,reset,
input data,
output detected
);
reg [2:0]state,next;
localparam s0=3'd0;
localparam s1=3'd1;
localparam s2=3'd2;
localparam s3=3'd3;
localparam s4=3'd4;
always@(posedge clk)begin
if (reset)
state<=s0;
else
state<=next;
end
always@(*)begin
case(state)
s0:next=data?s1:s0;
s1:next=data?s1:s2;
s2:next=data?s3:s0;
s3:next=data?s1:s4;
s4:next=data?s3:s0;
default next=s0;
endcase
end
assign detected=(state==s4);
endmodule

