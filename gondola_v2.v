module gondola_v2 (
    input  wire       clk,
    input  wire       rst_n,
    // ?????? (????)
    input  wire       b_1st,
    input  wire       b_2nd,
    // ????? (???????????)
    input  wire       b_up,
    input  wire       b_down,
    // ???????
    input  wire       b_open,
    input  wire       b_close,
    // ????????
    input  wire       s_1st,
    input  wire       s_2nd,
    // ????? (???????????????)
    input  wire       lock_g,
    // ??????
    output reg        l_1st,
    output reg        l_2nd,
    // ??????
    output reg        lock_d,
    output reg        c_open,
    output reg        c_close,
    output reg  [3:0] c_value,
    // ?????
    output reg  [1:0] mot_g
);

    // ???? (gondola_v1 ???)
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

    // ? ??????? (gondola_v1 ?????)
    always @(*) begin
        case (state)
            BRAKE_1F: begin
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
        // ??????
        l_1st = (state == BRAKE_1F);
        l_2nd = (state == BRAKE_2F);

        // ?????: ???(UP/DOWN)?????????
        // ????????? lock_d ???? (c_open ???? door_v2 ???????)
        lock_d = ((state == UP)   && (next_state == UP))   ||
                ((state == DOWN) && (next_state == DOWN));

        // ?????
        case (state)
            BRAKE_1F: mot_g = 2'b11;
            UP:       mot_g = 2'b01;
            BRAKE_2F: mot_g = 2'b11;
            DOWN:     mot_g = 2'b10;
            default:  mot_g = 2'b11;
        endcase

        // ????????
        // ????????:
        //  (a) ?????? (UP?BRAKE_2F ??? DOWN?BRAKE_1F)
        //  (b) 1????? b_up ??? b_open ?????
        //  (c) 2????? b_down ??? b_open ?????
        c_open = ((state == UP)   && (next_state == BRAKE_2F)) ||
                 ((state == DOWN) && (next_state == BRAKE_1F)) ||
                 ((state == BRAKE_1F) && (b_up   || b_open))   ||
                 ((state == BRAKE_2F) && (b_down || b_open));

        // ???: ???? b_close
        c_close = ((state == BRAKE_1F) || (state == BRAKE_2F)) && b_close;

        // ???????: ??4 (= 5?????)
        c_value = 4'd4;
    end

endmodule
