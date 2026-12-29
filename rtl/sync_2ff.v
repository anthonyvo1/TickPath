module sync_2ff (
    input  wire clk,
    input  wire din,
    output wire dout
);

    reg q1 = 0;
    reg q2 = 0;

    always @(posedge clk) begin
        q1 <= din;
        q2 <= q1;
    end

    assign dout = q2;

endmodule