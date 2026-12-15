module fsm_coin(
    input  clk, rst,
    input  I, J,
    output reg X, Y
);
    reg [1:0] state, next;

    localparam S0 = 2'd0; 
    localparam S1 = 2'd1; 
    localparam S2 = 2'd2;   

    always @(posedge clk) begin
        if (rst) state <= S0;
        else     state <= next;
    end

    always @(*) begin
        next = state;
        X = 1'b0;
        Y = 1'b0;

        case (state)
            S0: case ({I,J})
                    2'b00: next = S0;
                    2'b01: next = S1;
                    2'b10: next = S2;
                    2'b11: next = S0;
                endcase

            S1: case ({I,J})
                    2'b00: next = S1;
                    2'b01: next = S2;
                    2'b10: begin X = 1'b1; next = S0; end
                    2'b11: next = S1;
                endcase

            S2: case ({I,J})
                    2'b00: next = S2;
                    2'b01: begin X = 1'b1; next = S0; end
                    2'b10: begin X = 1'b1; Y = 1'b1; next = S0; end
                    2'b11: next = S2;
                endcase

            default: next = S0;
        endcase
    end
endmodule
