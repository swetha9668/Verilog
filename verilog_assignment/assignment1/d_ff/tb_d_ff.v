module tb_d_ff;
wire q;
reg d,clk,reset;
d_ff dut (.clk(clk), .reset(reset), .d(d), .q(q));
always #5 clk=~clk;
initial begin
$monitor ("time=%0t clk=%b d=%b reset=%b q=%b",$time, clk,d, reset,q);
$dumpfile("d_ff.vcd");
$dumpvars(0,tb_d_ff);
clk=0;reset=0;d=1;
#10;reset=1;
#10;d=1;
#10;d=0;
#10;d=1;
#10;$finish;
end
endmodule
