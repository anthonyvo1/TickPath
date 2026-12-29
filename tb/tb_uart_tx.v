`timescale 1ns / 1ps

module tb_uart_tx();

    reg        clk;
    reg        rst;
    reg  [7:0] data;
    reg        start;
    wire       tx;
    wire       busy;

    uart_tx #(.CLK_HZ(1000), .BAUD(100)) dut (
        .clk(clk),
        .rst(rst),
        .data(data),
        .start(start),
        .tx(tx),
        .busy(busy)
    );

    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        rst   = 1;
        data  = 8'h00;
        start = 0;
        #20;
        rst = 0;
        #20;

        // send the byte 0xA5 (binary 10100101)
        data  = 8'hA5;
        start = 1;
        #10;
        start = 0;

        // wait for the whole frame to go out
        #1200;

        $finish;
    end

endmodule