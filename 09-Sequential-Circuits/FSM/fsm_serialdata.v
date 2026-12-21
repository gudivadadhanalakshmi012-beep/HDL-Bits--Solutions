module top_module(
    input clk,
    input in,
    input reset,    // Synchronous reset
    output [7:0] out_byte,
    output done
); //
     parameter IDLE  = 3'd0,
              DATA  = 3'd1,
              STOP  = 3'd2,
              DONE  = 3'd3,
              ERROR = 3'd4;

    reg [2:0] state, next_state;
    reg [2:0] count;
    reg [7:0] data_reg;
    // Use FSM from Fsm_serial
    always @(*) begin
        case (state)

            IDLE: begin
                if (in == 1'b0)
                    next_state = DATA;
                else
                    next_state = IDLE;
            end

            DATA: begin
                if (count == 3'd7)
                    next_state = STOP;
                else
                    next_state = DATA;
            end

            STOP: begin
                if (in == 1'b1)
                    next_state = DONE;
                else
                    next_state = ERROR;
            end

            DONE: begin
                if (in == 1'b0)
                    next_state = DATA;
                else
                    next_state = IDLE;
            end

            ERROR: begin
                if (in == 1'b1)
                    next_state = IDLE;
                else
                    next_state = ERROR;
            end

            default: next_state = IDLE;

        endcase
    end

    // State register, counter, and datapath
    always @(posedge clk) begin
        if (reset) begin
            state <= IDLE;
            count <= 3'd0;
            data_reg <= 8'd0;
        end
        else begin
            state <= next_state;

            if (state == DATA) begin
                count <= count + 1'b1;
                data_reg <= {in, data_reg[7:1]};
            end
            else begin
                count <= 3'd0;
            end
        end
    end

    // New: Datapath to latch input bits.
     assign out_byte = data_reg;
    assign done = (state == DONE);

endmodule
