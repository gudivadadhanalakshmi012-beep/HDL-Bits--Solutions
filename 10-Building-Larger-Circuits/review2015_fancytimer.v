module top_module (
    input clk,
    input reset,      // Synchronous reset
    input data,
    output [3:0] count,
    output counting,
    output done,
    input ack );
     reg [3:0] state, next_state;
    reg [9:0] timer;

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

            W: begin
                if (timer == 10'd999 && count == 0)
                    next_state = F;
                else
                    next_state = W;
            end

            F: next_state = ack ? A : F;

            default: next_state = A;
        endcase
    end

    // Shift register and down counter
    always @(posedge clk) begin
        if (reset)
            count <= 4'd0;
        else begin
            if (state == S1 ||
                state == S2 ||
                state == S3 ||
                state == S4)
                count <= {count[2:0], data};

            else if (state == W &&
                     timer == 10'd999 &&
                     count != 0)
                count <= count - 1'b1;
        end
    end

    // 1000-cycle counter
    always @(posedge clk) begin
        if (reset)
            timer <= 10'd0;
        else if (state == W) begin
            if (timer == 10'd999)
                timer <= 10'd0;
            else
                timer <= timer + 1'b1;
        end
        else
            timer <= 10'd0;
    end

    // Output logic
    assign counting = (state == W);

    assign done = (state == F);

endmodule
