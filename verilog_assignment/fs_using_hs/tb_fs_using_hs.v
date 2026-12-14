module tb_fs_using_hs;
    reg a, b, c;
    wire diff, borrow;
    integer i;

    full_subtractor dut (.a(a), .b(b), .c(c), .diff(diff), .borrow(borrow));

    initial begin
        $monitor("time=%0t a=%b b=%b c=%b diff=%b borrow=%b",
                 $time, a, b, c, diff, borrow);

        for (i = 0; i < 8; i = i + 1) begin
            {a, b, c} = i;
            #10;
        end
        $finish;
    end
endmodule
