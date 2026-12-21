module top_module(
    input clk,
    input [7:0] in,
    input reset,    // Synchronous reset
    output [23:0] out_bytes,
    output done); //
     parameter BYTE1 = 2'b00,
              BYTE2 = 2'b01,
              BYTE3 = 2'b10,
              DONE  = 2'b11;
    reg [1:0] state, next_state;

    // FSM from fsm_ps2
     always @(*) begin
        case (state)

            BYTE1: begin
                if (in[3])
                    next_state = BYTE2;
                else
                    next_state = BYTE1;
            end

            BYTE2: begin
                next_state = BYTE3;
            end

            BYTE3: begin
                next_state = DONE;
            end

            DONE: begin
                if (in[3])
                    next_state = BYTE2;
                else
                    next_state = BYTE1;
            end

            default: next_state = BYTE1;

        endcase
    end

    // New: Datapath to store incoming bytes.always @(posedge clk) begin
always @(posedge clk) begin
        if (reset) begin
            state <= BYTE1;
            out_bytes <= 24'b0;
        end
        else begin
            state <= next_state;
            out_bytes <= {out_bytes[15:0], in};
        end
    end

    // Output logic
    assign done = (state == DONE);

endmodule
