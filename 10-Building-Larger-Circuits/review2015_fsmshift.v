module top_module (
    input clk,
    input reset,      // Synchronous reset
    output shift_ena);
     reg [2:0] state;

    always @(posedge clk) begin
        if (reset)
            state <= 3'd0;
        else if (state < 3'd4)
            state <= state + 1'b1;
        else
            state <= 3'd4;
    end

    assign shift_ena = (state < 3'd4);

endmodule
