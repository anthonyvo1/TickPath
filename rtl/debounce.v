module debounce #(
    parameter CLK_HZ    = 100_000_000,
    parameter STABLE_MS = 10
) (
    input  wire clk,
    input  wire btn_in,
    output wire btn_out
);

    localparam LIMIT = (CLK_HZ / 1000) * STABLE_MS;

    wire btn_sync;
    sync_2ff u_sync (.clk(clk), .din(btn_in), .dout(btn_sync));

    reg [$clog2(LIMIT)-1:0] cnt   = 0;
    reg                     state = 0;

    always @(posedge clk) begin
        if (btn_sync == state)
            cnt <= 0;
        else if (cnt == LIMIT - 1) begin
            state <= btn_sync;
            cnt   <= 0;
        end else
            cnt <= cnt + 1;
    end

    assign btn_out = state;

endmodule