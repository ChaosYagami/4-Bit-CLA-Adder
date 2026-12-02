// tb_top_part1.v
// it goes to Vivado. Short dividers/debounce (parameters) so it runs quickly; the logic is the
// same as on the board. Checks every run mode, the on-chip checker (including that the fault
// button makes it report an error) and the pin-ID frequencies.
`timescale 1ns/1ps
module tb_top_part1;
    reg         clk = 0;
    reg  [15:0] sw = 0;
    reg  [3:0]  btn = 0;
    wire [15:0] led;
    wire [7:0]  ja, jb;
    wire [3:0]  an0, an1;
    wire [7:0]  seg0, seg1;
    integer     fails = 0, checks = 0, i, toggles;
    reg         prev;

    always #5 clk = ~clk;   // 100 MHz

    top_part1 #(.DIV_MAN(10), .DIV_SCOPE(10), .DIV_SLOW(20), .DIV_CHECK(4), .DEB_N(4)) dut (
        .clk(clk), .sw(sw), .btn(btn), .led(led), .D0_AN(an0), .D0_SEG(seg0),
        .D1_AN(an1), .D1_SEG(seg1), .ja(ja), .jb(jb));

    task press(input integer k);
        begin
            btn[k] = 1; repeat (12) @(posedge clk); btn[k] = 0; repeat (12) @(posedge clk);
        end
    endtask
    task check(input cond, input [8*60:1] what);
        begin
            checks = checks + 1;
            if (!cond) begin fails = fails + 1; $display("FAIL t=%0t: %0s (led=%b ja=%b)", $time, what, led, ja); end
            else $display("ok   t=%0t: %0s", $time, what);
        end
    endtask

    initial begin
        // ---- mode 0 MAN: a = 1001, b = 0110, c0 = 1 -> 1 0000
        sw = 16'b0000_0001_0110_1001;
        repeat (100) @(posedge clk);
        check(led[4:0] == 5'b10000, "MAN: 9 + 6 + 1 = 16 on LEDs (cout=1, sum=0000)");
        check(dut.mode == 3'd0 && led[15] == 0, "MAN: no checker error");
        sw = 16'b0000_0000_0011_0101;           // 5 + 3 + 0 = 8
        repeat (100) @(posedge clk);
        check(led[4:0] == 5'b01000, "MAN: 5 + 3 + 0 = 8");

        // ---- mode 1 CARRY (sw[0] = 0 selects the scope rate)
        sw = 16'd0;
        press(2);
        check(dut.mode == 3'd1, "btn2 -> mode 1 CARRY");
        repeat (40) @(posedge clk);
        toggles = 0; prev = ja[2];
        for (i = 0; i < 400; i = i + 1) begin
            @(posedge clk);
            if (ja[2] !== prev) toggles = toggles + 1;
            prev = ja[2];
        end
        check(toggles >= 30, "CARRY: cout_q toggles every clock");
        check(led[3:0] == 4'b1111 || led[3:0] == 4'b0000, "CARRY: sum_q is 1111 or 0000");
        check(led[4] == ~led[0], "CARRY: cout_q = NOT sum_q[0] (1111/0 or 0000/1)");
        check(led[15] == 0, "CARRY: checker found no error");
        sw[0] = 1;                               // slow (1 Hz on the board) rate
        repeat (40) @(posedge clk);
        toggles = 0; prev = ja[2];
        for (i = 0; i < 400; i = i + 1) begin @(posedge clk); if (ja[2] !== prev) toggles = toggles + 1; prev = ja[2]; end
        check(toggles >= 19 && toggles <= 21, "CARRY with sw[0] = 1: half the toggle rate (slow clock)");
        sw[0] = 0;

        // ---- mode 3 CHECK
        press(2);
        check(dut.mode == 3'd3, "btn2 -> mode 3 CHECK");
        repeat (100) @(posedge clk);
        check(led[14] == 0, "CHECK: PASS not set before a full sweep");
        repeat (512 * 4 + 50) @(posedge clk);
        check(led[14] == 1 && led[15] == 0, "CHECK: PASS after one 512-vector sweep, no ERR");
        btn[1] = 1; repeat (40) @(posedge clk); btn[1] = 0; repeat (20) @(posedge clk);
        check(led[15] == 1 && led[14] == 0, "CHECK: fault button -> ERR set, PASS off");
        repeat (100) @(posedge clk);
        check(led[15] == 1, "CHECK: ERR is sticky");
        press(3);
        check(led[15] == 0, "CHECK: btn3 reset clears ERR");
        repeat (512 * 4 + 50) @(posedge clk);
        check(led[14] == 1 && led[15] == 0, "CHECK: PASS again after reset");

        // ---- mode 4 PINID
        press(2);
        check(dut.mode == 3'd4, "btn2 -> mode 4 PINID");
        repeat (300) @(posedge clk);
        toggles = 0; prev = ja[0];
        for (i = 0; i < 1280; i = i + 1) begin @(posedge clk); if (ja[0] !== prev) toggles = toggles + 1; prev = ja[0]; end
        check(toggles == 20, "PINID: ja[0] toggles every 64 cycles (781.25 kHz)");
        check(ja == jb, "PINID: jb carries the same pattern");

        // ---- back to MAN
        press(2);
        check(dut.mode == 3'd0, "btn2 -> back to mode 0");
        $display("RESULT tb_top_part1: %0d checks, %0d failures", checks, fails);
        $finish;
    end
endmodule
