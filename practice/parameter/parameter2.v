module practice #(parameter WIDTH = 4)();
  localparam MAX = 2**WIDTH - 1;
  initial $display("%m WIDTH=%0d MAX=%0d",
                   WIDTH, MAX);
endmodule
module top;
  practice u1();
  practice #(.WIDTH(8)) u2();
  practice u3();
endmodule

