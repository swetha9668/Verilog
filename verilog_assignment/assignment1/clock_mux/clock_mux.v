module d_ff(
    input clk, reset,
    input d,
    output reg q
);
    always @(posedge clk) begin
        if (reset)
            q <= 1'b0;
        else
            q <= d;
    end
endmodule

module clock_mux(
input pclk_62,pclk_250,reset,
input [1:0]bit_rate,
output pclk
);
wire sel62,sel250;
wire en_62,en_250;
assign sel62= (bit_rate==2'b00);
assign sel250= (bit_rate==2'b10);

d_ff ff1(.clk(pclk_62), .reset(reset), .d(sel62&~en_250), .q(en_62));
d_ff ff2(.clk(pclk_250), .reset(reset), .d(sel250&~en_62), .q(en_250));
assign pclk=(pclk_62&en_62)|(pclk_250&en_250);
endmodule
