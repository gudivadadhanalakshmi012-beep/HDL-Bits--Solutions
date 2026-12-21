module top_module (
    input clk,
    input reset,   // Synchronous reset
    input s,
    input w,
    output z
);
    parameter A  = 3'd0,
              B  = 3'd1,
              C0 = 3'd2,
              C1 = 3'd3,
              D0 = 3'd4,
              D1 = 3'd5,
              D2 = 3'd6,
              E  = 3'd7;

    reg [2:0] state, next_state;

    // State transition logic
    always @(*) begin
        case (state)

            A: begin
                if (s)
                    next_state = B;
                else
                    next_state = A;
            end

            B: begin
                if (w)
                    next_state = C1;
                else
                    next_state = C0;
            end

            C0: begin
                if (w)
                    next_state = D1;
                else
                    next_state = D0;
            end

            C1: begin
                if (w)
                    next_state = D2;
                else
                    next_state = D1;
            end

            D0: begin
                next_state = B;
            end

            D1: begin
                if (w)
                    next_state = E;
                else
                    next_state = B;
            end

            D2: begin
                if (w)
                    next_state = B;
                else
                    next_state = E;
            end

            E: begin
                if (w)
                    next_state = C1;
                else
                    next_state = C0;
            end

            default: next_state = A;

        endcase
    end

    // State register with synchronous reset
    always @(posedge clk) begin
        if (reset)
            state <= A;
        else
            state <= next_state;
    end

    // Moore output logic
    assign z = (state == E);

endmodule
