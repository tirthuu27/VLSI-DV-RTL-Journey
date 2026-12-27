module tb_rca_4bit;
    reg  [3:0] a, b;
    reg        cin;
    wire [3:0] sum;
    wire       cout;

    // Instantiate DUT
    rca_4bit dut (
        .a(a), .b(b), .cin(cin),
        .sum(sum), .cout(cout)
    );

    initial begin
        $display("Time | A  + B  + Cin | Cout Sum (Dec)");
        $monitor("%4t | %d + %d +  %b  |  %b   %d", $time, a, b, cin, cout, sum);

        // Test cases
        a = 4'd3;  b = 4'd5;  cin = 0; #10; // 3 + 5 = 8
        a = 4'd9;  b = 4'd6;  cin = 0; #10; // 9 + 6 = 15
        a = 4'd15; b = 4'd1;  cin = 0; #10; // 15 + 1 = 16 (cout=1, sum=0)
        a = 4'd7;  b = 4'd8;  cin = 1; #10; // 7 + 8 + 1 = 16 (cout=1, sum=0)
        a = 4'd15; b = 4'd15; cin = 1; #10; // 15 + 15 + 1 = 31 (cout=1, sum=15)

        $finish;
    end
endmodule
