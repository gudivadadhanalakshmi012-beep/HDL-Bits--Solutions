module top_module(
    input clk,
    input load,
    input [255:0] data,
    output [255:0] q 
); 

 wire [255:0] next_q;

genvar i, j;

generate
    for (i = 0; i < 16; i = i + 1) begin: row
        for (j = 0; j < 16; j = j + 1) begin: col

            wire [3:0] count;

            assign count =
                {3'b0, q[((i+15)%16)*16 + ((j+15)%16)]} +
                {3'b0, q[((i+15)%16)*16 + j]} +
                {3'b0, q[((i+15)%16)*16 + ((j+1)%16)]} +
                {3'b0, q[i*16 + ((j+15)%16)]} +
                {3'b0, q[i*16 + ((j+1)%16)]} +
                {3'b0, q[((i+1)%16)*16 + ((j+15)%16)]} +
                {3'b0, q[((i+1)%16)*16 + j]} +
                {3'b0, q[((i+1)%16)*16 + ((j+1)%16)]};

            assign next_q[i*16+j] =
                (count == 3) ||
                ((count == 2) && q[i*16+j]);

        end
    end
endgenerate

always @(posedge clk) begin
    if (load)
        q <= data;
    else
        q <= next_q;
end
   
endmodule
