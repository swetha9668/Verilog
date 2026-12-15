module mux2_1(
input i0,i1,s,
output y
);
assign y=(i0&~s|i1&s);
endmodule

module mux4_1(
input i0,i1,i2,i3,s0,s1,
output y);
wire a,b;
mux2_1 mux1(.i0(i0), .i1(i1), .s(s0), .y(a));
mux2_1 mux2(.i0(i2), .i1(i3), .s(s0), .y(b));
mux2_1 mux3(.i0(a), .i1(b), .s(s1), .y(y));
endmodule

