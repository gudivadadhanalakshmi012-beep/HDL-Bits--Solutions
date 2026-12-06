module top_module (input x, input y, output z);
wire z1, z2, z3, z4;

    // Instantiate subcircuits A and B
    A IA1 (.x(x), .y(y), .z(z1));
    B IB1 (.x(x), .y(y), .z(z2));
    A IA2 (.x(x), .y(y), .z(z3));
    B IB2 (.x(x), .y(y), .z(z4));

    // Combine outputs through OR, AND, and XOR gates
    assign z = (z1 | z2) ^ (z3 & z4);

endmodule

// Submodule A: z = (x ^ y) & x
module A (
    input x, 
    input y, 
    output z
);
    assign z = (x ^ y) & x;
endmodule

// Submodule B: z = ~(x ^ y)
module B (
    input x, 
    input y, 
    output z
);
    assign z = ~(x ^ y);
endmodule
