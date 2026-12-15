module tb_encoder4_2;
    wire [1:0]y;
    reg [3:0]d;
    reg en;

    encoder4_2 dut (.d(d), .en(en), .y(y));

    initial begin
        $dumpfile("encoder.vcd");
        $dumpvars(0, tb_encoder4_2);
        $monitor("time=%0t d=%b en=%b, y=%b",
                 $time, d, en, y);

        en=0; d=4'b0001; 
        #10; en=1;d=4'b0001;
        #10; en=1;d=4'b0010;
        #10; en=1;d=4'b0100;
	#10; en=1;d=4'b1000;
        #10; $finish;
    end
endmodule
