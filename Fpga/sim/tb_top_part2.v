// tb_top_part2.v
// (short dividers/debounce). Checks every run mode, the button toggles, the full 2^18
// exhaustive on-chip check, the fault button and the pin-ID mode.
`timescale 1ns/1ps
module tb_top_part2;
    reg         clk = 0;
    reg  [15:0] sw = 0;
    reg  [3:0]  btn = 0;
    wire [15:0] led;
    wire [7:0]  ja, jb;
    wire [3:0]  an0, an1;
    wire [7:0]  seg0, seg1;
    integer     fails = 0, checks = 0, i, t_s7, t_s4, n_s4_wrong;
    reg         p7, p4;

    always #5 clk = ~clk;

    top_part2 #(.DIV_MAN(10), .DIV_SCOPE(10), .DIV_SLOW(20), .DIV_CHECK(4), .DEB_N(4)) dut (
        .clk(clk), .sw(sw), .btn(btn), .led(led), .D0_AN(an0), .D0_SEG(seg0),
        .D1_AN(an1), .D1_SEG(seg1), .ja(ja), .jb(jb));

    task press(input integer k);
        begin
            btn[k] = 1; repeat (12) @(posedge clk); btn[k] = 0; repeat (12) @(posedge clk);
        end
    endtask
    task check(input cond, input [8*64:1] what);
        begin
            checks = checks + 1;
            if (!cond) begin fails = fails + 1; $display("FAIL t=%0t: %0s (led=%b ja=%b)", $time, what, led, ja); end
            else $display("ok   t=%0t: %0s", $time, what);
        end
    endtask

    initial begin
        // ---- mode 0 MAN: a = 3F, b = 41
        sw = {8'h41, 8'h3F};
        repeat (100) @(posedge clk);
        check(led[7:0] == 8'h80 && led[9:8] == 2'b01, "MAN mode 0: 3F + 41 = 80, cout0 = 1 (F + 1 carries), cout1 = 0");
        press(1);
        repeat (100) @(posedge clk);
        check(led[10] == 1, "MAN: btn1 toggles SIMD_MODE to 1");
        check(led[7:0] == 8'h70 && led[8] == 1 && led[9] == 0, "MAN mode 1: lanes 3+4 = 7, F+1 = 0 with cout0 = 1");
        press(0);
        repeat (100) @(posedge clk);
        check(led[11] == 1 && led[7:0] == 8'h71, "MAN: btn0 sets cin0 = 1, mode 1: 71");
        press(1);
        repeat (100) @(posedge clk);
        check(led[10] == 0 && led[7:0] == 8'h81, "MAN mode 0 with cin0: 3F + 41 + 1 = 81");
        check(led[15] == 0, "MAN: no checker error");

        // ---- mode 1 CARRY (sw[0] = 0 selects the scope rate)
        sw = 16'd0;
        press(2);
        check(dut.mode == 3'd1, "btn2 -> mode 1 CARRY");
        repeat (40) @(posedge clk);
        t_s7 = 0; p7 = ja[3];
        for (i = 0; i < 400; i = i + 1) begin
            @(posedge clk); if (ja[3] !== p7) t_s7 = t_s7 + 1; p7 = ja[3];
        end
        check(t_s7 >= 30, "CARRY: S7 toggles every clock");
        check((led[7:0] == 8'hFF && led[9] == 0) || (led[7:0] == 8'h00 && led[9] == 1), "CARRY: FF/0 or 00/1");
        check(led[15] == 0, "CARRY: no checker error");

        // ---- mode 2 GATE
        press(2);
        check(dut.mode == 3'd2, "btn2 -> mode 2 GATE");
        repeat (40) @(posedge clk);
        t_s4 = 0; n_s4_wrong = 0; p4 = ja[4];
        for (i = 0; i < 400; i = i + 1) begin
            @(posedge clk);
            if (ja[4] !== p4) t_s4 = t_s4 + 1; p4 = ja[4];
            if (dut.en && dut.vcnt == 2 && (jb[0] !== 1'b1)) n_s4_wrong = n_s4_wrong + 1;
        end
        check(t_s4 >= 30, "GATE: S4 toggles every clock as SIMD_MODE toggles");
        check(n_s4_wrong == 0, "GATE: cout0 stays 1");
        check(led[15] == 0, "GATE: no checker error");

        // ---- mode 3 CHECK (2^18 vectors at DIV_CHECK = 4)
        press(2);
        check(dut.mode == 3'd3, "btn2 -> mode 3 CHECK");
        repeat (1000) @(posedge clk);
        check(led[14] == 0, "CHECK: PASS not set before a full sweep");
        repeat (262144 * 4 + 100) @(posedge clk);
        check(led[14] == 1 && led[15] == 0, "CHECK: PASS after a full 2^18 sweep, no ERR");
        btn[1] = 1; repeat (40) @(posedge clk); btn[1] = 0; repeat (20) @(posedge clk);
        check(led[15] == 1 && led[14] == 0, "CHECK: fault button -> ERR set");
        press(3);
        check(led[15] == 0, "CHECK: reset clears ERR");

        // ---- mode 4 PINID
        press(2);
        check(dut.mode == 3'd4, "btn2 -> mode 4 PINID");
        repeat (300) @(posedge clk);
        t_s7 = 0; p7 = ja[7];
        for (i = 0; i < 16384 * 2; i = i + 1) begin @(posedge clk); if (ja[7] !== p7) t_s7 = t_s7 + 1; p7 = ja[7]; end
        check(t_s7 == 4, "PINID: ja[7] toggles every 8192 cycles (6.10 kHz)");
        press(2);
        check(dut.mode == 3'd0, "btn2 -> back to mode 0");
        $display("RESULT tb_top_part2: %0d checks, %0d failures", checks, fails);
        $finish;
    end
endmodule
