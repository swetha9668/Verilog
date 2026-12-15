module half_subtractor(
input a,b,
output diff,
output borrow
);

assign diff=a^b;
assign borrow=~a&b;
endmodule
