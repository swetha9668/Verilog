module mux2_1(
input i0,i1,s,
output y
);
wire a,b,c;
not(a,s);
and (b,i0,a);
and(c,i1,s);
or (y,b,c);
endmodule
