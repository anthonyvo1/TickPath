module seq_detect (
    input  wire clk,
    input  wire rst,
    input  wire din,
    output wire found
);

    localparam S0 = 2'd0;
    localparam S1 = 2'd1;
    localparam S2 = 2'd2;
    localparam S3 = 2'd3;

    reg [1:0] state;
    reg [1:0] next_state;

    // Block 1: remember the current state
    always @(posedge clk) begin
        if (rst)
            state <= S0;
        else
            state <= next_state;
    end

    // Block 2: decide the next state
    always @(*) begin
        next_state = state;
        case (state)
            S0: if (din)  next_state = S1;
            S1: if (!din) next_state = S2;
            S2: if (din)  next_state = S3;
                else      next_state = S0;
            S3: if (din)  next_state = S1;
                else      next_state = S2;
            default:      next_state = S0;
        endcase
    end

    // Block 3: the output
    assign found = (state == S3);

endmodule