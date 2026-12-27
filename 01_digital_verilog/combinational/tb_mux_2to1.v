module tb_mux_2to1;
    reg a, b, sel;
    wire y;

    mux_2to1 dut (.a(a), .b(b), .sel(sel), .y(y));

    initial begin
        $display("Sel A B | Y");
        $monitor(" %b  %b %b | %b", sel, a, b, y);

        sel = 0; a = 0; b = 1; #10; // y = 0
        sel = 0; a = 1; b = 0; #10; // y = 1
        sel = 1; a = 0; b = 1; #10; // y = 1
        sel = 1; a = 1; b = 0; #10; // y = 0

        $finish;
    end
endmodule
