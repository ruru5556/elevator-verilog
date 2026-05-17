module door_v2 (
    input  wire       clk,
    input  wire       rst_n,
    input  wire       b_open,
    input  wire       b_close,
    input  wire       s_open,
    input  wire       s_close,
    input  wire       lock_d,        // ??????: ???????????
    input  wire       c_open,        // ??????: ?????
    input  wire       c_close,       // ??????: ?????
    input  wire [3:0] c_value,       // ??????: ???????
    output reg  [1:0] mot_d
);

    // ?????
    localparam BRAKE_CLOSED = 2'd0;
    localparam OPENING      = 2'd1;
    localparam BRAKE_OPENED = 2'd2;
    localparam CLOSING      = 2'd3;

    reg [1:0] state, next_state;
    reg [3:0] cnt_open;  // ?????????

    // ? ?????? + ????
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state    <= BRAKE_CLOSED;
            cnt_open <= 4'd0;
        end else begin
            state <= next_state;

            // ??????
            case (state)
                OPENING: begin
                    // OPENING ?? BRAKE_OPENED ???????? c_value ????
                    if (next_state == BRAKE_OPENED)
                        cnt_open <= c_value;
                end
                BRAKE_OPENED: begin
                    // ???????????
                    if (cnt_open > 0)
                        cnt_open <= cnt_open - 1;
                end
            endcase
        end
    end

    // ? ???????
    always @(*) begin
        case (state)
            BRAKE_CLOSED: begin
                // ????? & ???????????????
                if ((!lock_d && c_open) || b_open)
                    next_state = OPENING;
                else
                    next_state = BRAKE_CLOSED;
            end
            OPENING: begin
                if (s_open) next_state = BRAKE_OPENED;
                else        next_state = OPENING;
            end
            BRAKE_OPENED: begin
                // ?????????????????????????
                if (cnt_open == 0 || b_close || c_close)
                    next_state = CLOSING;
                else
                    next_state = BRAKE_OPENED;
            end
            CLOSING: begin
                // ?????? b_open ???????????
                if (b_open)       next_state = OPENING;
                else if (s_close) next_state = BRAKE_CLOSED;
                else              next_state = CLOSING;
            end
            default:              next_state = BRAKE_CLOSED;
        endcase
    end

    // ? ??????
    always @(*) begin
        case (state)
            BRAKE_CLOSED: mot_d = 2'b11;
            OPENING:      mot_d = 2'b01;
            BRAKE_OPENED: mot_d = 2'b11;
            CLOSING:      mot_d = 2'b10;
            default:      mot_d = 2'b11;
        endcase
    end

endmodule
