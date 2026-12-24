module tb_shift_reg();

    reg        clk;
    reg        rst;
    reg        din;
    wire [3:0] q;

    shift_reg #(.WIDTH(4)) dut (
        .clk(clk),
        .rst(rst),
        .din(din),
        .q(q)
    );

    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        rst = 1;
        din = 0;
        #20;
        rst = 0;
        din = 1;  #10;
        din = 0;  #10;
        din = 1;  #10;
        din = 1;  #10;
        din = 0;  #40;
        $finish;
    end

endmodule