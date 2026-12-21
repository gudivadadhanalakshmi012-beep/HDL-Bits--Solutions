module top_module (
    input clk,
    input reset,      // Synchronous reset
    input data,
    output shift_ena,
    output counting,
    input done_counting,
    output done,
    input ack );
    reg [3:0] state, next_state;

    parameter A  = 4'd0,
              B  = 4'd1,
              C  = 4'd2,
              D  = 4'd3,
              S1 = 4'd4,
              S2 = 4'd5,
              S3 = 4'd6,
              S4 = 4'd7,
              W  = 4'd8,
              F  = 4'd9;

    // State register
    always @(posedge clk) begin
        if (reset)
            state <= A;
        else
            state <= next_state;
    end

    // Next-state logic
    always @(*) begin
        case (state)
            A: next_state = data ? B : A;
            B: next_state = data ? C : A;
            C: next_state = data ? C : D;
            D: next_state = data ? S1 : A;

            S1: next_state = S2;
            S2: next_state = S3;
            S3: next_state = S4;
            S4: next_state = W;

            W: next_state = done_counting ? F : W;

            F: next_state = ack ? A : F;

            default: next_state = A;
        endcase
    end

    // Output logic
    assign shift_ena = (state == S1) ||
                       (state == S2) ||
                       (state == S3) ||
                       (state == S4);

    assign counting = (state == W);

    assign done = (state == F);

endmodule
