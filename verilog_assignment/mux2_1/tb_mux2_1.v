module tb_mux2_1;
reg i0,i1,s;
wire y;
mux2_1 dut (.i0(i0), .i1(i1), .s(s), .y(y));
initial begin
        $dumpfile("mux2_1.vcd");
        $dumpvars(0, tb_mux2_1);
        $monitor("time=%0t i0=%b i1=%b s=%b y=%b ",
                 $time, i0, i1, s, y);

        s=0; i0 = 0;
        #10;s=1; i1 = 1;
        #10; $finish;
    end
endmodule 
