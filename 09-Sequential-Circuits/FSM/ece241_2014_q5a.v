module top_module (
    input clk,
    input areset,
    input x,
    output z
); 
     parameter S0 = 2'b00,
              S1 = 2'b01,
              S2 = 2'b10,
              S3 = 2'b11;

    reg [1:0] state, next_state;

    // State transition logic
    always @(*) begin
        case (state)

            S0: begin
                if (x)
                    next_state = S1;
                else
                    next_state = S0;
            end

            S1: begin
                if (x)
                    next_state = S2;
                else
                    next_state = S3;
            end

            S2: begin
                if (x)
                    next_state = S2;
                else
                    next_state = S3;
            end

            S3: begin
                if (x)
                    next_state = S2;
                else
                    next_state = S3;
            end

            default: next_state = S0;

        endcase
    end

    // State register with asynchronous reset
    always @(posedge clk or posedge areset) begin
        if (areset)
            state <= S0;
        else
            state <= next_state;
    end

    // Moore output logic
    assign z = (state == S1 || state == S3);

endmodule
