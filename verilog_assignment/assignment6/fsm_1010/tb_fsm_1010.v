module tb_fsm_1010;
    reg clk, rst, data;
    wire detected;

    fsm_1010 dut (.clk(clk), .reset(reset), .data(data), .detected(detected));

    always #5 clk = ~clk;

    initial begin
        $dumpfile("fsm_1010.vcd");
        $dumpvars(0, tb_fsm_1010);
        $monitor("time=%0t data=%b detected=%b", $time, data, detected);

        clk = 0; rst = 1; data = 0;
        #12; rst = 0;

        #10; data = 1;
        #10; data = 0;
        #10; data = 1;
        #10; data = 0;    
        #10; data = 1;
        #10; data = 0; 
        #20; $finish;
    end
endmodule
