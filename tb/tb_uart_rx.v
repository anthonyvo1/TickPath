`timescale 1ns / 1ps

module tb_uart_rx();

    reg        clk;
    reg        rst;
    reg        rx;
    wire [7:0] data;
    wire       valid;

    uart_rx #(.CLK_HZ(1000), .BAUD(100)) dut (
        .clk(clk),
        .rst(rst),
        .rx(rx),
        .data(data),
        .valid(valid)
    );

    initial clk = 0;
    always #5 clk = ~clk;

    // Plays the role of the sender: one start bit, 8 data bits (LSB first), one stop bit.
    // Each bit lasts 100 ns, which is 10 clock ticks.
    task send_byte(input [7:0] b);
        integer i;
        begin
            rx = 0;  #100;
            for (i = 0; i < 8; i = i + 1) begin
                rx = b[i];  #100;
            end
            rx = 1;  #100;
        end
    endtask

    // Print a line every time the receiver reports a byte
    always @(posedge clk) begin
        if (valid)
            $display("time=%0d ns  received 0x%02h", $time, data);
    end

    initial begin
        rst = 1;
        rx  = 1;
        #20;
        rst = 0;
        #20;

        send_byte(8'h35);
        #200;
        send_byte(8'hC2);
        #200;

        $finish;
    end

endmodule