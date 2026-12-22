module top_module();
    reg clk;
    reg in;
    reg [2:0] s;
    wire out;

    q7 uut (
        .clk(clk),
        .in(in),
        .s(s),
        .out(out)
    );

    initial begin
        clk = 0;
        in = 0;
        s = 3'd2;

        #10 s = 3'd6;
        #10 begin
            s = 3'd2;
            in = 1;
        end

        #10 begin
            s = 3'd7;
            in = 0;
        end

        #10 begin
            s = 3'd0;
            in = 1;
        end

        #30 in = 0;
    end

    always #5 clk = ~clk;

endmodule
