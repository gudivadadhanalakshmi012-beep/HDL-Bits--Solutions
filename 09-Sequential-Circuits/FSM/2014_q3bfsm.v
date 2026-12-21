module top_module (
    input clk,
    input reset,   // Synchronous reset
    input x,
    output z
);
    reg [2:0] state, next_state;

    // State transition logic
    always @(*) begin
        case (state)

            3'b000: begin
                if (x)
                    next_state = 3'b001;
                else
                    next_state = 3'b000;
            end

            3'b001: begin
                if (x)
                    next_state = 3'b100;
                else
                    next_state = 3'b001;
            end

            3'b010: begin
                if (x)
                    next_state = 3'b001;
                else
                    next_state = 3'b010;
            end

            3'b011: begin
                if (x)
                    next_state = 3'b010;
                else
                    next_state = 3'b001;
            end

            3'b100: begin
                if (x)
                    next_state = 3'b100;
                else
                    next_state = 3'b011;
            end

            default: next_state = 3'b000;

        endcase
    end

    // State register with synchronous reset
    always @(posedge clk) begin
        if (reset)
            state <= 3'b000;
        else
            state <= next_state;
    end

    // Moore output logic
    assign z = (state == 3'b011) ||
               (state == 3'b100);

endmodule
