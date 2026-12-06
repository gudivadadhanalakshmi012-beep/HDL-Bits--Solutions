module top_module( 
    input [99:0] a, b,
    input cin,
    output [99:0] cout,
    output [99:0] sum );
// Instantiate an array of 100 full adders.
    // The carry-in vector concatenates {cout[98:0], cin} to ripple the carry from bit 0 to bit 99.
    fadd adders[99:0] (
        .a(a),
        .b(b),
        .cin({cout[98:0], cin}),
        .cout(cout),
        .sum(sum)
    );

endmodule

// 1-bit Full Adder module
module fadd( 
    input a, b, cin,
    output cout, sum );

    assign sum  = a ^ b ^ cin;
    assign cout = (a & b) | (b & cin) | (a & cin);
endmodule
