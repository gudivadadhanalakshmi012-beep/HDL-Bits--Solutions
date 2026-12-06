// 1. Continuous assignment
    assign out_assign = a ^ b;

    // 2. Combinational always block (blocking assignment)
    always @(*) begin
        out_always_comb = a ^ b;
    end

    // 3. Clocked always block (non-blocking assignment)
    always @(posedge clk) begin
        out_always_ff <= a ^ b;
    end
