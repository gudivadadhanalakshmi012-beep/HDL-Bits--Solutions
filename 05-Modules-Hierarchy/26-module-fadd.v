module top_module (
    input [31:0] a,
    input [31:0] b,
    output [31:0] sum
);
    wire [15:0] sum_low, sum_high;
    wire cout_low, cout_high;

    // Lower 16 bits (carry-in = 0)
    add16 low_adder (
        .a(a[15:0]),
        .b(b[15:0]),
        .cin(1'b0),
        .sum(sum_low),
        .cout(cout_low)
    );

    // Upper 16 bits (carry-in = cout from lower 16-bit adder)
    add16 high_adder (
        .a(a[31:16]),
        .b(b[31:16]),
        .cin(cout_low),
        .sum(sum_high),
        .cout(cout_high)
    );

    // Combine both 16-bit sums into 32-bit sum
    assign sum = {sum_high, sum_low};

endmodule

module add1 (
    input a,
    input b,
    input cin,
    output sum,
    output cout
);
    // Full adder logic
    assign sum  = a ^ b ^ cin;
    assign cout = (a & b) | (a & cin) | (b & cin);

endmodule
