`timescale 1ns / 1ps

module tb_sync_2ff();

    reg  clk;
    reg  din;
    wire dout;

    sync_2ff dut (
        .clk(clk),
        .din(din),
        .dout(dout)
    );

    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        din = 0;
        #22;
        din = 1;
        #50;
        din = 0;
        #50;
        $finish;
    end

endmodule