module uart_rx #(
    parameter CLK_HZ = 100_000_000,
    parameter BAUD   = 115200
) (
    input  wire       clk,
    input  wire       rst,
    input  wire       rx,
    output reg  [7:0] data  = 8'd0,
    output reg        valid = 1'b0
);

    localparam CLKS_PER_BIT = CLK_HZ / BAUD;
    localparam HALF_BIT     = CLKS_PER_BIT / 2;

    localparam IDLE  = 2'd0;
    localparam START = 2'd1;
    localparam DATA  = 2'd2;
    localparam STOP  = 2'd3;

    wire rx_sync;
    sync_2ff u_sync (.clk(clk), .din(rx), .dout(rx_sync));

    reg [1:0]                      state   = IDLE;
    reg [$clog2(CLKS_PER_BIT)-1:0] clk_cnt = 0;
    reg [2:0]                      bit_idx = 0;

    always @(posedge clk) begin
        valid <= 1'b0;

        if (rst) begin
            state   <= IDLE;
            clk_cnt <= 0;
            bit_idx <= 0;
        end else begin
            case (state)

                IDLE: begin
                    clk_cnt <= 0;
                    bit_idx <= 0;
                    if (rx_sync == 1'b0)
                        state <= START;
                end

                START: begin
                    if (clk_cnt == HALF_BIT - 1) begin
                        clk_cnt <= 0;
                        if (rx_sync == 1'b0)
                            state <= DATA;
                        else
                            state <= IDLE;
                    end else
                        clk_cnt <= clk_cnt + 1;
                end

                DATA: begin
                    if (clk_cnt == CLKS_PER_BIT - 1) begin
                        clk_cnt       <= 0;
                        data[bit_idx] <= rx_sync;
                        if (bit_idx == 7)
                            state <= STOP;
                        else
                            bit_idx <= bit_idx + 1;
                    end else
                        clk_cnt <= clk_cnt + 1;
                end

                STOP: begin
                    if (clk_cnt == CLKS_PER_BIT - 1) begin
                        clk_cnt <= 0;
                        valid   <= 1'b1;
                        state   <= IDLE;
                    end else
                        clk_cnt <= clk_cnt + 1;
                end

            endcase
        end
    end

endmodule