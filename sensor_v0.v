module sensor_v0 (
    input  wire       clk,
    input  wire       rst_n,
    input  wire [1:0] mot_g,    // elevator_v0?????
    output reg        s_1st,
    output reg        s_2nd
);

    // mot_g ?????(elevator_v0?????)
    localparam MOT_FREE  = 2'b00;
    localparam MOT_UP    = 2'b01;
    localparam MOT_DOWN  = 2'b10;
    localparam MOT_BRAKE = 2'b11;

    // ?????
    localparam S_1ST      = 2'd0;  // 1?????
    localparam UP_STATE   = 2'd1;  // ???
    localparam S_2ND      = 2'd2;  // 2?????
    localparam DOWN_STATE = 2'd3;  // ???

    reg [1:0] state, next_state;
    reg [3:0] cnt;

    // ? ?????? + ???? (??????)
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state <= S_1ST;
            cnt   <= 4'd0;
        end else begin
            state <= next_state;
            // ???????
            case (state)
                S_1ST: begin
                    if (mot_g == MOT_UP) cnt <= 4'd4;  // ????????
                end
                UP_STATE: begin
                    if (cnt > 0) cnt <= cnt - 1;        // ???????
                end
                S_2ND: begin
                    if (mot_g == MOT_DOWN) cnt <= 4'd4; // ????????
                end
                DOWN_STATE: begin
                    if (cnt > 0) cnt <= cnt - 1;
                end
            endcase
        end
    end

    // ? ??????? (???????)
    always @(*) begin
        case (state)
            S_1ST: begin
                if (mot_g == MOT_UP) next_state = UP_STATE;
                else                 next_state = S_1ST;
            end
            UP_STATE: begin
                if (cnt == 0)        next_state = S_2ND;
                else                 next_state = UP_STATE;
            end
            S_2ND: begin
                if (mot_g == MOT_DOWN) next_state = DOWN_STATE;
                else                   next_state = S_2ND;
            end
            DOWN_STATE: begin
                if (cnt == 0)        next_state = S_1ST;
                else                 next_state = DOWN_STATE;
            end
            default:                 next_state = S_1ST;
        endcase
    end

    // ? ?????? (???????)
    always @(*) begin
        s_1st = (state == S_1ST);
        s_2nd = (state == S_2ND);
    end

endmodule
