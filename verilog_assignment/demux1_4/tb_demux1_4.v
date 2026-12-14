module tb_demux1_4;
reg y,s0,s1;
wire i0,i1,i2,i3;
demux1_4 dut (.y(y), .s0(s0), .s1(s1), .i0(i0), .i1(i1), .i2(i2), .i3(i3));
initial begin
$monitor("time=%0t y=%b s0=%b s1=%b i0=%b i1=%b i2=%b i3=%b", $time, y, s0, s1, i0,i1,i2,i3);
s1=0;s0=0;y=1;
#10;s1=0;s0=1;
#10;s1=1;s0=0;
#10;s1=1;s0=1;
#10; $finish;
end
endmodule
