module elevator_v0 (
    input  wire       clk,
    input  wire       rst_n,
    input  wire       b_1st,
    input  wire       b_2nd,
    input  wire       s_1st,
    input  wire       s_2nd,
    output reg  [1:0] mot_g
);

    // ?????????????
    localparam BRAKE_1F = 2'd0;
    localparam UP       = 2'd1;
    localparam BRAKE_2F = 2'd2;
    localparam DOWN     = 2'd3;

    // ?????????????????
    reg [1:0] state, next_state;

    // ? ?????? (??????)
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            state <= BRAKE_1F;
        else
            state <= next_state;
    end

    // ? ??????? (???????)
    always @(*) begin
        case (state)
            BRAKE_1F: begin
                if (b_2nd) next_state = UP;
                else       next_state = BRAKE_1F;
            end
            UP: begin
                if (s_2nd) next_state = BRAKE_2F;
                else       next_state = UP;
            end
            BRAKE_2F: begin
                if (b_1st) next_state = DOWN;
                else       next_state = BRAKE_2F;
            end
            DOWN: begin
                if (s_1st) next_state = BRAKE_1F;
                else       next_state = DOWN;
            end
            default:       next_state = BRAKE_1F;
        endcase
    end

    // ? ?????? (???????)
    always @(*) begin
        case (state)
            BRAKE_1F: mot_g = 2'b11;  // BRAKE
            UP:       mot_g = 2'b01;  // UP
            BRAKE_2F: mot_g = 2'b11;  // BRAKE
            DOWN:     mot_g = 2'b10;  // DOWN
            default:  mot_g = 2'b11;
        endcase
    end

endmodule