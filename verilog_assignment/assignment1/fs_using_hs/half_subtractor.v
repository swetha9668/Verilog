module half_subtractor(
    input  a, b,
    output d,
    output br
);
    assign d = a ^ b;
    assign br = ~a & b;
endmodule
