// carry_gate.v : cin1 = cout0 AND NOT(simd_mode)
`timescale 1ns/1ps
module carry_gate (
    input  wire cout0,
    input  wire simd_mode,
    output wire cin1
);
    assign cin1 = cout0 & ~simd_mode;
endmodule
