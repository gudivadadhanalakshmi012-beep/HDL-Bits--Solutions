module top_module(
    input [31:0] a,
    input [31:0] b,
    output [31:0] sum

);

    wire [15:0] sum_low;
    wire        cout_low;
    wire [15:0] sum_high_0;
    wire [15:0] sum_high_1;

    // Lower 16-bit adder (cin = 0)
    add16 add_low (
        .a(a[15:0]),
        .b(b[15:0]),
        .cin(1'b0),
        .sum(sum_low),
        .cout(cout_low)
    );

    // Upper 16-bit adders for cin = 0 and cin = 1
    add16 add_high_0 (
        .a(a[31:16]),
        .b(b[31:16]),
        .cin(1'b0),
        .sum(sum_high_0),
        .cout() // unused
    );

    add16 add_high_1 (
        .a(a[31:16]),
        .b(b[31:16]),
        .cin(1'b1),
        .sum(sum_high_1),
        .cout() // unused
    );

    // 2-to-1 MUX controlled by cout_low
    assign sum[15:0]  = sum_low;
    assign sum[31:16] = cout_low ? sum_high_1 : sum_high_0;


endmodule
