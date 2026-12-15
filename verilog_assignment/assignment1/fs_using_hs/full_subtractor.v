module full_subtractor(
input a,b,c,
output diff,borrow
 );
wire d1,br1,br2;
half_subtractor hs1 (.a(a), .b(b), .d(d1), .br(br1));
half_subtractor hs2 (.a(d1), .b(c), .d(diff), .br(br2));
assign borrow=br1|br2;
endmodule
