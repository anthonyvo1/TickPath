`timescale 1ns / 1ps

module tb_seq_detect();

    reg  clk;
    reg  rst;
    reg  din;
    wire found;

    seq_detect dut (
        .clk(clk),
        .rst(rst),
        .din(din),
        .found(found)
    );

    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        rst = 1;
        din = 0;
        #20;
        rst = 0;

        // bit stream: 1 0 1 1 0 1 0 0 1 0 1 0 0
        din = 1; #10;
        din = 0; #10;
        din = 1; #10;
        din = 1; #10;
        din = 0; #10;
        din = 1; #10;
        din = 0; #10;
        din = 0; #10;
        din = 1; #10;
        din = 0; #10;
        din = 1; #10;
        din = 0; #10;
        din = 0; #30;

        $finish;
    end

endmodule