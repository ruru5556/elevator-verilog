module elevator_v2 (
    input  wire clk,
    input  wire rst_n,
    // ??????
    input  wire b_1st,
    input  wire b_2nd,
    input  wire b_up,
    input  wire b_down,
    input  wire b_open,
    input  wire b_close,
    // ?????(????)
    output wire l_1st,
    output wire l_2nd,
    // ???????(???????)
    output wire [1:0] mot_g,
    output wire [1:0] mot_d
);

    // ????
    wire       w_s_1st;     // ???????? ? gondola
    wire       w_s_2nd;
    wire       w_s_open;    // ?????? ? gondola/door
    wire       w_s_close;
    wire       w_lock_d;    // gondola ? door
    wire       w_c_open;
    wire       w_c_close;
    wire [3:0] w_c_value;
    wire [1:0] w_mot_g;     // gondola ? sensor_v0
    wire [1:0] w_mot_d;     // door ? sensor_v01

    // gondola_v2 ? lock_g ??????????????=????
    // ? s_close == 0 ??? lock_g = 1
    wire w_lock_g = ~w_s_close;

    // ???????
    gondola_v2 u_gondola (
        .clk     (clk),
        .rst_n   (rst_n),
        .b_1st   (b_1st),
        .b_2nd   (b_2nd),
        .b_up    (b_up),
        .b_down  (b_down),
        .b_open  (b_open),
        .b_close (b_close),
        .s_1st   (w_s_1st),
        .s_2nd   (w_s_2nd),
        .lock_g  (w_lock_g),
        .l_1st   (l_1st),
        .l_2nd   (l_2nd),
        .lock_d  (w_lock_d),
        .c_open  (w_c_open),
        .c_close (w_c_close),
        .c_value (w_c_value),
        .mot_g   (w_mot_g)
    );

    // ????
    door_v2 u_door (
        .clk     (clk),
        .rst_n   (rst_n),
        .b_open  (b_open),
        .b_close (b_close),
        .s_open  (w_s_open),
        .s_close (w_s_close),
        .lock_d  (w_lock_d),
        .c_open  (w_c_open),
        .c_close (w_c_close),
        .c_value (w_c_value),
        .mot_d   (w_mot_d)
    );

    // ??????????
    sensor_v0 u_sensor_g (
        .clk    (clk),
        .rst_n  (rst_n),
        .mot_g  (w_mot_g),
        .s_1st  (w_s_1st),
        .s_2nd  (w_s_2nd)
    );

    // ????????
    sensor_v01 u_sensor_d (
        .clk     (clk),
        .rst_n   (rst_n),
        .mot_d   (w_mot_d),
        .s_open  (w_s_open),
        .s_close (w_s_close)
    );

    // ???????
    assign mot_g = w_mot_g;
    assign mot_d = w_mot_d;

endmodule
