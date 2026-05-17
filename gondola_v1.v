module gondola_v1 (
    input  wire       clk,
    input  wire       rst_n,
    input  wire       b_1st,
    input  wire       b_2nd,
    input  wire       s_1st,
    input  wire       s_2nd,
    input  wire       lock_g,    // ????: ?????????
    output reg        l_1st,     // 1??????
    output reg        l_2nd,     // 2??????
    output reg        lock_d,    // ???: ????????????
    output reg  [1:0] mot_g
);

    // ?????
    localparam BRAKE_1F = 2'd0;
    localparam UP       = 2'd1;
    localparam BRAKE_2F = 2'd2;
    localparam DOWN     = 2'd3;

    reg [1:0] state, next_state;

    // ? ??????
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            state <= BRAKE_1F;
        else
            state <= next_state;
    end

    // ? ???????
    always @(*) begin
        case (state)
            BRAKE_1F: begin
                // ?????????????????????
                if (b_2nd && !lock_g) next_state = UP;
                else                  next_state = BRAKE_1F;
            end
            UP: begin
                if (s_2nd)            next_state = BRAKE_2F;
                else                  next_state = UP;
            end
            BRAKE_2F: begin
                if (b_1st && !lock_g) next_state = DOWN;
                else                  next_state = BRAKE_2F;
            end
            DOWN: begin
                if (s_1st)            next_state = BRAKE_1F;
                else                  next_state = DOWN;
            end
            default:                  next_state = BRAKE_1F;
        endcase
    end

    // ? ??????
    always @(*) begin
        // ?????
        l_1st = (state == BRAKE_1F);
        l_2nd = (state == BRAKE_2F);

        // ?????: ???(UP/DOWN)?????????
        lock_d = (state == UP) || (state == DOWN);

        // ?????
        case (state)
            BRAKE_1F: mot_g = 2'b11;
            UP:       mot_g = 2'b01;
            BRAKE_2F: mot_g = 2'b11;
            DOWN:     mot_g = 2'b10;
            default:  mot_g = 2'b11;
        endcase
    end

endmodule