// simd_adder8.v : SIMD-reconfigurable 8-bit adder
// mode 0: one 8-bit add, cout0 propagates into cin1.
// mode 1: two independent 4-bit adds, cin1 forced to 0.
`timescale 1ns/1ps
module simd_adder8 (
    input  wire [7:0] a,
    input  wire [7:0] b,
    input  wire       cin0,
    input  wire       simd_mode,
    output wire [7:0] sum,
    output wire       cout0,
    output wire       cout1
);
    wire cin1;
    cla4       cla0 (.a(a[3:0]), .b(b[3:0]), .cin(cin0), .sum(sum[3:0]), .cout(cout0));
    carry_gate gate (.cout0(cout0), .simd_mode(simd_mode), .cin1(cin1));
    cla4       cla1 (.a(a[7:4]), .b(b[7:4]), .cin(cin1), .sum(sum[7:4]), .cout(cout1));
endmodule
