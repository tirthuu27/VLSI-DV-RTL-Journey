module half_adder_tb;

reg a, b;
wire sum, carry;

integer i;

half_adder dut (
    .a(a),
    .b(b),
    .sum(sum),
    .carry(carry)
);

initial begin
  
  
  	                  $display("A B | Sum Carry");
  $monitor("%b %b |  %b   %b", a, b,  sum, carry);

    for (i=0; i<4; i=i+1) begin

        {a,b} = i;
        #10;

        if (sum !== (a ^ b) ||
            carry !== (a & b))
            $display("FAIL");
        else
            $display("PASS");

    end

    $finish;

end

endmodule
