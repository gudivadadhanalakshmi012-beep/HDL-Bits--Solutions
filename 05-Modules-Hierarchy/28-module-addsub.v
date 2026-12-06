module top_module(
    input [31:0] a,
    input [31:0] b,
    input sub,
    output [31:0] sum
);
wire [31:0] b_xor;
    wire        cout_low;

    // 32-bit XOR with replicated sub control signal
    assign b_xor = b ^ {32{sub}};

    // Lower 16-bit adder (cin = sub)
    add16 add_low (
        .a(a[15:0]),
        .b(b_xor[15:0]),
        .cin(sub),
        .sum(sum[15:0]),
        .cout(cout_low)
    );

    // Upper 16-bit adder (cin = cout_low)
    add16 add_high (
        .a(a[31:16]),
        .b(b_xor[31:16]),
        .cin(cout_low),
        .sum(sum[31:16]),
        .cout() // unused
    );
endmodule
