module tb_clock_mux;
    reg pclk_62, pclk_250, reset;
    reg [1:0] rate;
    wire pclk;

    clock_mux dut (.pclk_62(pclk_62), .pclk_250(pclk_250),
                 .reset(reset), .bit_rate(rate), .pclk(pclk));

    always #8 pclk_62  = ~pclk_62;   
    always #2 pclk_250 = ~pclk_250;    

    initial begin
        $dumpfile("clk_mux.vcd");
        $dumpvars(0, tb_clock_mux);

        pclk_62 = 0; pclk_250 = 0; reset = 1; rate = 2'b00;
        #20; reset = 0;
        #100; rate = 2'b10;        
        #200; rate = 2'b00;          
        #200; $finish;
    end
endmodule
