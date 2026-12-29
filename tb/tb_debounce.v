`timescale 1ns / 1ps

module tb_debounce();

    reg  clk;
    reg  btn_in;
    wire btn_out;

    debounce #(.CLK_HZ(1000), .STABLE_MS(10)) dut (
        .clk(clk),
        .btn_in(btn_in),
        .btn_out(btn_out)
    );

    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        btn_in = 0;
        #100;

        // bouncy press: flickers before settling
        btn_in = 1; #20;
        btn_in = 0; #20;
        btn_in = 1; #30;
        btn_in = 0; #20;

        // steady press
        btn_in = 1; #400;

        // bouncy release
        btn_in = 0; #20;
        btn_in = 1; #20;
        btn_in = 0; #400;

        $finish;
    end

endmodule