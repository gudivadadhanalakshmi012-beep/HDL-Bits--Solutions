module top_module(
    input clk,
    input in,
    input reset,    // Synchronous reset
    output [7:0] out_byte,
    output done
); //
    parameter IDLE   = 3'd0,
              DATA   = 3'd1,
              PARITY = 3'd2,
              STOP   = 3'd3,
              DONE   = 3'd4,
              ERROR  = 3'd5;

    reg [2:0] state, next_state;
    reg [2:0] count;
    reg [7:0] data_reg;
    reg odd;
    
     // Modify FSM and datapath from Fsm_serialdata
     always @(*) begin
        case (state)

            IDLE: begin
                if (!in)
                    next_state = DATA;
                else
                    next_state = IDLE;
            end

            DATA: begin
                if (count == 3'd7)
                    next_state = PARITY;
                else
                    next_state = DATA;
            end

            PARITY: begin
                next_state = STOP;
            end

            STOP: begin
                if (!in)
                    next_state = ERROR;
                else if (odd)
                    next_state = DONE;
                else
                    next_state = IDLE;
            end

            DONE: begin
                if (!in)
                    next_state = DATA;
                else
                    next_state = IDLE;
            end

            ERROR: begin
                if (in)
                    next_state = IDLE;
                else
                    next_state = ERROR;
            end

            default: next_state = IDLE;

        endcase
    end

    // State register and datapath
    always @(posedge clk) begin
        if (reset) begin
            state <= IDLE;
            count <= 3'd0;
            data_reg <= 8'd0;
            odd <= 1'b0;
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

            if (state == DATA || state == PARITY)
                odd <= odd ^ in;
            else
                odd <= 1'b0;
        end
    end

    // New: Add parity checking.
    assign out_byte = data_reg;
    assign done = (state == DONE);

endmodule
