
module blinky1(
    input wire clk,
    output wire [3:0] led
);

    reg [25:0] count = 0;

    always @(posedge clk)
        count <= count + 1;

    assign led = count[25:22];

endmodule
