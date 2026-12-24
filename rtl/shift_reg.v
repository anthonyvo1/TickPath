module shift_reg #(parameter WIDTH = 8) (
    input  wire clk,
    input  wire rst,
    input  wire din,
    output reg  [WIDTH-1:0] q // we want it 8 bit. so we took 8 bit and subtract 1, making [7:0]
);

    always @(posedge clk) begin
        if (rst)
            q <= 0;
        else
            q <= {q[WIDTH-2:0], din};
    end

endmodule