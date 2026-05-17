module elevator_system (
    input  wire       clk,
    input  wire       rst_n,
    input  wire       b_1st,
    input  wire       b_2nd,
    output wire [1:0] mot_g,
    output wire       s_1st,    // ????????
    output wire       s_2nd     // ????????
);

    // ????(2???????????)
    wire [1:0] w_mot_g;
    wire       w_s_1st;
    wire       w_s_2nd;

    // elevator_v0 ????????
    elevator_v0 u_elevator (
        .clk    (clk),
        .rst_n  (rst_n),
        .b_1st  (b_1st),
        .b_2nd  (b_2nd),
        .s_1st  (w_s_1st),    // sensor_v0 ???????
        .s_2nd  (w_s_2nd),    // sensor_v0 ???????
        .mot_g  (w_mot_g)     // sensor_v0 ???
    );

    // sensor_v0 ????????
    sensor_v0 u_sensor (
        .clk    (clk),
        .rst_n  (rst_n),
        .mot_g  (w_mot_g),    // elevator_v0 ???????
        .s_1st  (w_s_1st),
        .s_2nd  (w_s_2nd)
    );

    // ?????????????(???????)
    assign mot_g = w_mot_g;
    assign s_1st = w_s_1st;
    assign s_2nd = w_s_2nd;

endmodule
