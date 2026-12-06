module top_module( 
    input [399:0] a, b,
    input cin,
    output cout,
    output [399:0] sum );
wire [99:0] carry;

    // Instantiate the first BCD adder (digit 0) connected to top-level cin
    bcd_fadd inst0 (
        .a(a[3:0]),
        .b(b[3:0]),
        .cin(cin),
        .cout(carry[0]),
        .sum(sum[3:0])
    );

    // Use a generate block to instantiate the remaining 99 BCD adders (digits 1 to 99)
    genvar i;
    generate
        for (i = 1; i < 100; i = i + 1) begin : bcd_adder_chain
            bcd_fadd inst (
                .a(a[4*i + 3 : 4*i]),
                .b(b[4*i + 3 : 4*i]),
                .cin(carry[i-1]),
                .cout(carry[i]),
                .sum(sum[4*i + 3 : 4*i])
            );
        end
    endgenerate

    // Assign the final carry-out to the top-level cout
    assign cout = carry[99];
endmodule
