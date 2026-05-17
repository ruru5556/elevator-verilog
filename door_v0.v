module door_v0 (
    input  wire       clk,
    input  wire       rst_n,
    input  wire       b_open,
    input  wire       b_close,
    input  wire       s_open,
    input  wire       s_close,
    output reg  [1:0] mot_d
);

    // ?????
    localparam BRAKE_CLOSED = 2'd0;  // ?????
    localparam OPENING      = 2'd1;  // ????
    localparam BRAKE_OPENED = 2'd2;  // ?????
    localparam CLOSING      = 2'd3;  // ????

    reg [1:0] state, next_state;

    // ? ?????? (??????)
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            state <= BRAKE_CLOSED;
        else
            state <= next_state;
    end

    // ? ??????? (???????)
    always @(*) begin
        case (state)
            BRAKE_CLOSED: begin
                if (b_open) next_state = OPENING;
                else        next_state = BRAKE_CLOSED;
            end
            OPENING: begin
                if (s_open) next_state = BRAKE_OPENED;
                else        next_state = OPENING;
            end
            BRAKE_OPENED: begin
                if (b_close) next_state = CLOSING;
                else         next_state = BRAKE_OPENED;
            end
            CLOSING: begin
                // ???????????: b_open ???????????
                if (b_open)       next_state = OPENING;
                else if (s_close) next_state = BRAKE_CLOSED;
                else              next_state = CLOSING;
            end
            default:              next_state = BRAKE_CLOSED;
        endcase
    end

    // ? ?????? (???????)
    always @(*) begin
        case (state)
            BRAKE_CLOSED: mot_d = 2'b11;  // BRAKE
            OPENING:      mot_d = 2'b01;  // OPEN
            BRAKE_OPENED: mot_d = 2'b11;  // BRAKE
            CLOSING:      mot_d = 2'b10;  // CLOSE
            default:      mot_d = 2'b11;
        endcase
    end

endmodule