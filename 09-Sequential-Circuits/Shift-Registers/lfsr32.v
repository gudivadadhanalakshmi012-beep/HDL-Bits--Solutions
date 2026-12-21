module top_module(
    input clk,
    input reset,    // Active-high synchronous reset to 32'h1
    output [31:0] q
); 
always @(posedge clk) begin
    if (reset)
        q <= 32'h00000001;
    else begin
        q <= (q >> 1) ^ ({32{q[0]}} & 32'h80200003);
    end
end

    
endmodule
