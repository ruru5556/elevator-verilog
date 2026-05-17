module sensor_v01 (
    input  wire       clk,
    input  wire       rst_n,
    input  wire [1:0] mot_d,
    output reg        s_open,
    output reg        s_close
);

    // mot_d ?????
    localparam MOT_FREE  = 2'b00;
    localparam MOT_OPEN  = 2'b01;
    localparam MOT_CLOSE = 2'b10;
    localparam MOT_BRAKE = 2'b11;

    // ????
    localparam S_CLOSED  = 2'd0;  // ????
    localparam OPENING   = 2'd1;  // ????
    localparam S_OPENED  = 2'd2;  // ????
    localparam CLOSING   = 2'd3;  // ????

    reg [1:0] state, next_state;
    reg [3:0] cnt_d;

    // ? ?????? + ????
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state <= S_CLOSED;
            cnt_d <= 4'd0;
        end else begin
            state <= next_state;
            // ??????
            case (state)
                S_CLOSED: begin
                    if (mot_d == MOT_OPEN) cnt_d <= 4'd4;
                end
                OPENING: begin
                    if (cnt_d > 0) cnt_d <= cnt_d - 1;
                end
                S_OPENED: begin
                    if (mot_d == MOT_CLOSE) cnt_d <= 4'd4;
                end
                CLOSING: begin
                    if (cnt_d > 0) cnt_d <= cnt_d - 1;
                end
            endcase
        end
    end

    // ? ???????
    always @(*) begin
        case (state)
            S_CLOSED: begin
                if (mot_d == MOT_OPEN) next_state = OPENING;
                else                   next_state = S_CLOSED;
            end
            OPENING: begin
                if (cnt_d == 0)        next_state = S_OPENED;
                else                   next_state = OPENING;
            end
            S_OPENED: begin
                if (mot_d == MOT_CLOSE) next_state = CLOSING;
                else                    next_state = S_OPENED;
            end
            CLOSING: begin
                if (cnt_d == 0)        next_state = S_CLOSED;
                else                   next_state = CLOSING;
            end
            default:                   next_state = S_CLOSED;
        endcase
    end

    // ? ??????
    always @(*) begin
        s_open  = (state == S_OPENED);
        s_close = (state == S_CLOSED);
    end

endmodule
