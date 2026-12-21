module top_module (
    input clk,
    input reset,
    input [3:1] s,
    output fr3,
    output fr2,
    output fr1,
    output dfr
); 
 parameter EMPTY    = 3'd0,
              LOW_UP   = 3'd1,
              LOW_DOWN = 3'd2,
              MID_UP   = 3'd3,
              MID_DOWN = 3'd4,
              FULL     = 3'd5;

    reg [2:0] state, next_state;

    // State transition logic
    always @(*) begin
        next_state = state;

        case (s)

            3'b000: begin
                next_state = EMPTY;
            end

            3'b001: begin
                case (state)
                    EMPTY:
                        next_state = LOW_UP;

                    MID_UP, MID_DOWN, FULL:
                        next_state = LOW_DOWN;

                    default:
                        next_state = state;
                endcase
            end

            3'b011: begin
                case (state)
                    EMPTY, LOW_UP, LOW_DOWN:
                        next_state = MID_UP;

                    FULL:
                        next_state = MID_DOWN;

                    default:
                        next_state = state;
                endcase
            end

            3'b111: begin
                next_state = FULL;
            end

            default: begin
                next_state = state;
            end

        endcase
    end

    // State register with synchronous reset
    always @(posedge clk) begin
        if (reset)
            state <= EMPTY;
        else
            state <= next_state;
    end

    // Output logic
    assign fr1 = (state != FULL);

    assign fr2 = (state == EMPTY ||
                  state == LOW_UP ||
                  state == LOW_DOWN);

    assign fr3 = (state == EMPTY);

    assign dfr = (state == EMPTY ||
                  state == LOW_DOWN ||
                  state == MID_DOWN);

endmodule
