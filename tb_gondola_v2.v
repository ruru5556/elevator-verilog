`timescale 1ns / 1ps

module tb_gondola_v2;

    // ??
    reg clk;
    reg rst_n;
    reg b_1st, b_2nd;
    reg b_up, b_down;
    reg b_open, b_close;
    reg s_1st, s_2nd;
    reg lock_g;

    // ??
    wire       l_1st;
    wire       l_2nd;
    wire       lock_d;
    wire       c_open;
    wire       c_close;
    wire [3:0] c_value;
    wire [1:0] mot_g;

    // ??????????
    gondola_v2 dut (
        .clk     (clk),
        .rst_n   (rst_n),
        .b_1st   (b_1st),
        .b_2nd   (b_2nd),
        .b_up    (b_up),
        .b_down  (b_down),
        .b_open  (b_open),
        .b_close (b_close),
        .s_1st   (s_1st),
        .s_2nd   (s_2nd),
        .lock_g  (lock_g),
        .l_1st   (l_1st),
        .l_2nd   (l_2nd),
        .lock_d  (lock_d),
        .c_open  (c_open),
        .c_close (c_close),
        .c_value (c_value),
        .mot_g   (mot_g)
    );

    // ??????
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // ???????
    initial begin
        // ???
        rst_n   = 0;
        b_1st   = 0;
        b_2nd   = 0;
        b_up    = 0;
        b_down  = 0;
        b_open  = 0;
        b_close = 0;
        s_1st   = 0;
        s_2nd   = 0;
        lock_g  = 0;

        // ??10: ??????
        #10 rst_n = 1;

        // ??30: ????? (?????????????)
        #20 lock_g = 1;

        // ??50: ??????2???? ? ??????
        #20 b_2nd = 1;

        // ??60: ???????????
        #10 b_2nd = 0;
        lock_g = 0;

        // ??80: 2???? ? ?????
        #20 b_2nd = 1;
        // ??90: ??
        #10 b_2nd = 0;

        // ??130: 2??? (???? c_open ?1????????)
        #40 s_2nd = 1;
        // ??140: ??????
        #10 s_2nd = 0;

        // ??160: 2????? b_down ? ???????
        #20 b_down = 1;
        // ??170: ??
        #10 b_down = 0;

        // ??200: 1???? ? ????
        #30 b_1st = 1;
        // ??210: ??
        #10 b_1st = 0;

        // ??250: 1??? (?c_open ???)
        #40 s_1st = 1;
        // ??260: ??????
        #10 s_1st = 0;

        // ??290: b_close ? c_close ????
        #30 b_close = 1;
        // ??300: ??
        #10 b_close = 0;

        // ??320: ??
        #20 $finish;
    end

endmodule